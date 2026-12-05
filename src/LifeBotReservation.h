/*
 * Shared bot reservations for Playerbots Life modules
 * Copyright (C) 2026 iCore
 * SPDX-License-Identifier: GPL-2.0-or-later
 */

#ifndef LIFE_BOT_RESERVATION_H
#define LIFE_BOT_RESERVATION_H

#include <cstdint>
#include <ctime>
#include <mutex>
#include <string>
#include <unordered_map>
#include <utility>

#include "AccountMgr.h"
#include "Bot/CoaBotAccountGuard.h"
#include "DatabaseEnv.h"
#include "Log.h"
#include "QueryResult.h"

namespace PlayerbotsLife
{
    enum class ReservationOwner : std::uint8_t
    {
        CityLife,
        PvPLife,
        CustomLife
    };

    struct ReservationRegistry
    {
        std::mutex Mutex;
        std::unordered_map<std::uint32_t, ReservationOwner> Owners;
    };

    inline ReservationRegistry& GetReservationRegistry()
    {
        static ReservationRegistry registry;
        return registry;
    }

    inline bool IsReserved(std::uint32_t guidLow)
    {
        ReservationRegistry& registry = GetReservationRegistry();
        std::lock_guard<std::mutex> lock(registry.Mutex);
        return registry.Owners.find(guidLow) != registry.Owners.end();
    }

    // True when the character belongs to a bot account. The account name rule lives in CoaBotAccountGuard, so a
    // player account and every character on it stay outside the Life systems; this function only looks the name up,
    // and an empty or player-owned answer stays "not a bot". The answer is cached for one minute, and the cache is
    // dropped when the configured prefix changes.
    inline bool IsBotCharacter(std::uint32_t guidLow)
    {
        static std::mutex mutex;
        static std::unordered_map<std::uint32_t, std::pair<bool, std::time_t>> cache;
        static std::string cachedPrefix;

        std::string const prefix = CoaBotAccountGuard::Prefix();
        std::time_t const now = std::time(nullptr);

        {
            std::lock_guard<std::mutex> lock(mutex);
            if (cachedPrefix != prefix)
            {
                cache.clear();
                cachedPrefix = prefix;
            }

            auto const found = cache.find(guidLow);
            if (found != cache.end() && now - found->second.second < 60)
                return found->second.first;
        }

        bool isBot = false;
        if (QueryResult result =
                CharacterDatabase.Query("SELECT `account` FROM `characters` WHERE `guid` = {}", guidLow))
        {
            std::string accountName;
            if (AccountMgr::GetName(result->Fetch()[0].Get<std::uint32_t>(), accountName))
                isBot = CoaBotAccountGuard::IsBotAccountName(accountName);
        }

        std::lock_guard<std::mutex> lock(mutex);
        cache[guidLow] = { isBot, now };
        return isBot;
    }

    inline bool TryReserve(std::uint32_t guidLow, ReservationOwner owner)
    {
        // Hard CoA rule (2026-12-04): only a character of a bot account may be reserved as a Life bot; a player
        // character is never taken over by CityLife / PvPLife / CustomLife.
        if (!IsBotCharacter(guidLow))
        {
            LOG_ERROR("playerbots", "CoA: refusing to reserve character {} as a Life bot (owner {}): not a bot account",
                      guidLow, static_cast<std::uint32_t>(owner));
            return false;
        }

        ReservationRegistry& registry = GetReservationRegistry();
        std::lock_guard<std::mutex> lock(registry.Mutex);
        auto const [entry, inserted] = registry.Owners.emplace(guidLow, owner);
        return inserted || entry->second == owner;
    }

    inline bool IsReservedBy(std::uint32_t guidLow, ReservationOwner owner)
    {
        ReservationRegistry& registry = GetReservationRegistry();
        std::lock_guard<std::mutex> lock(registry.Mutex);
        auto found = registry.Owners.find(guidLow);
        return found != registry.Owners.end() && found->second == owner;
    }

    inline void Release(std::uint32_t guidLow, ReservationOwner owner)
    {
        ReservationRegistry& registry = GetReservationRegistry();
        std::lock_guard<std::mutex> lock(registry.Mutex);
        auto const entry = registry.Owners.find(guidLow);
        if (entry != registry.Owners.end() && entry->second == owner)
            registry.Owners.erase(entry);
    }
}

#endif
