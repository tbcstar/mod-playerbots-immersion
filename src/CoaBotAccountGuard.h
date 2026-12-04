/*
 * Shared bot reservations for Playerbots Life modules
 * Copyright (C) 2026 iCore
 * SPDX-License-Identifier: GPL-2.0-or-later
 */

#ifndef PLAYERBOTS_LIFE_BOT_ACCOUNT_GUARD_H
#define PLAYERBOTS_LIFE_BOT_ACCOUNT_GUARD_H

#include "AccountMgr.h"
#include "Config.h"
#include "DatabaseEnv.h"
#include "Log.h"
#include "QueryResult.h"

#include <cctype>
#include <cstdint>
#include <ctime>
#include <mutex>
#include <string>
#include <unordered_map>
#include <utility>

// Hard account boundary of the CoA operation (2026-12-04).
//
// The Life systems (CityLife, PvPLife, CustomLife) may only ever reserve a character whose account this module
// created itself: RandomPlayerbotFactory::CreateAccount writes <AiPlayerbot.RandomBotAccountPrefix><number>
// ("rndbot0", "rndbot17", ...), so a bot account is that prefix followed by digits and nothing else. A player
// character is never a CityLife/PvPLife bot, whatever the configuration says.
namespace PlayerbotsLife
{
    inline std::string BotAccountPrefix()
    {
        std::string prefix =
            sConfigMgr->GetOption<std::string>("AiPlayerbot.RandomBotAccountPrefix", "rndbot", false);
        if (prefix.empty())
            prefix = "rndbot";

        return prefix;
    }

    inline bool IsBotAccountName(std::string const& accountName)
    {
        std::string const prefix = BotAccountPrefix();
        if (accountName.size() <= prefix.size())
            return false;
        if (accountName.compare(0, prefix.size(), prefix) != 0)
            return false;

        for (std::size_t i = prefix.size(); i < accountName.size(); ++i)
            if (!std::isdigit(static_cast<unsigned char>(accountName[i])))
                return false;

        return true;
    }

    // Reads the character's account from the characters database; the answer is cached for one minute, and the
    // cache is dropped when the configured prefix changes.
    inline bool IsBotCharacter(std::uint32_t guidLow)
    {
        static std::mutex mutex;
        static std::unordered_map<std::uint32_t, std::pair<bool, std::time_t>> cache;
        static std::string cachedPrefix;

        std::string const prefix = BotAccountPrefix();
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
                isBot = IsBotAccountName(accountName);
        }

        std::lock_guard<std::mutex> lock(mutex);
        cache[guidLow] = { isBot, now };
        return isBot;
    }
}

#endif
