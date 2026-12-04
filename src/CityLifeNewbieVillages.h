/*
 * City Life - the newbie towns of the eight playable starting zones.
 * Copyright (C) 2026 iCore
 * SPDX-License-Identifier: GPL-2.0-or-later
 *
 * A hub belongs to a newbie town when it stands in one of the starting zones below or in one of the
 * custom CoA areas that the client reports for the starting villages. Only area and zone ids decide;
 * the names are for the log only. Keep in sync with Ai/Coa/World/CoaStartingAreas.h of mod-playerbots.
 */

#ifndef CITY_LIFE_NEWBIE_VILLAGES_H
#define CITY_LIFE_NEWBIE_VILLAGES_H

#include <cmath>
#include <cstdint>

namespace CityLife::NewbieVillages
{
    struct StartPoint
    {
        std::uint32_t zoneId;
        std::uint32_t mapId;
        float x;
        float y;
    };

    // The playable start of every race (world.playercreateinfo), including CoA's custom races.
    inline constexpr StartPoint STARTS[] = {
        {12, 0, -8949.99f, -132.49f},     // Elwynn Forest
        {1, 0, -6240.31f, 331.03f},       // Dun Morogh
        {14, 1, -618.52f, -4251.70f},     // Durotar
        {215, 1, -2917.61f, -257.98f},    // Mulgore
        {141, 1, 10311.28f, 832.46f},     // Teldrassil
        {85, 0, 1676.74f, 1678.30f},      // Tirisfal Glades
        {3430, 530, 10349.60f, -6357.50f},  // Eversong Woods
        {3524, 530, -3961.60f, -13931.20f}  // Azuremyst Isle
    };

    // Custom CoA areas of the starting villages (CoA client world map), seen in characters.zone.
    inline constexpr std::uint32_t VILLAGE_AREAS[] = {10138, 10139, 10140, 10143, 10144, 10146, 10197};

    // Capitals and haven cities: Silvermoon and the Exodar stand inside a starting zone, but they are
    // not newbie towns and keep their whole level window.
    inline constexpr std::uint32_t CITY_AREAS[] = {1519, 1637, 1537, 1657, 1638, 1497, 3557, 3556, 3703, 4395};

    struct CityPoint
    {
        std::uint32_t mapId;
        float x;
        float y;
    };

    inline constexpr CityPoint CITY_POINTS[] = {
        {0, -8856.7f, 604.2f},     // Stormwind
        {1, 1626.8f, -4366.9f},    // Orgrimmar
        {0, -4895.2f, -992.1f},    // Ironforge
        {1, 9920.9f, 2373.1f},     // Darnassus
        {1, -1242.1f, 62.9f},      // Thunder Bluff
        {0, 1568.0f, 247.5f},      // Undercity
        {530, -3989.9f, -11683.8f},  // Exodar
        {530, 9507.4f, -7212.8f},    // Silvermoon
        {530, -1861.1f, 5280.9f},    // Shattrath
        {571, 5849.2f, 611.0f}       // Dalaran
    };

    // How close to a start point a hub must stand to be treated as the village itself.
    inline constexpr float VillageRadius = 400.0f;
    // How close to a capital's centre a hub must stand to be the capital rather than the town next to it.
    inline constexpr float CityRadius = 450.0f;

    inline bool IsCityArea(std::uint32_t id)
    {
        for (std::uint32_t const city : CITY_AREAS)
            if (city == id)
                return true;
        return false;
    }

    inline bool IsCitySpot(std::uint32_t mapId, float x, float y)
    {
        for (CityPoint const& city : CITY_POINTS)
        {
            if (city.mapId != mapId)
                continue;
            float const dx = x - city.x;
            float const dy = y - city.y;
            if (dx * dx + dy * dy <= CityRadius * CityRadius)
                return true;
        }
        return false;
    }

    inline bool IsVillageArea(std::uint32_t areaId)
    {
        for (std::uint32_t const id : VILLAGE_AREAS)
            if (id == areaId)
                return true;
        return false;
    }

    inline bool IsStartingZone(std::uint32_t zoneId)
    {
        for (StartPoint const& start : STARTS)
            if (start.zoneId == zoneId)
                return true;
        return false;
    }

    // A town inside a starting zone is a newbie town: Brill, Razor Hill and Goldshire are as much
    // starting content as the villages themselves.
    inline bool IsNewbieZone(std::uint32_t zoneId)
    {
        return IsStartingZone(zoneId) || IsVillageArea(zoneId);
    }

    inline bool NearStart(std::uint32_t mapId, float x, float y)
    {
        for (StartPoint const& start : STARTS)
        {
            if (start.mapId != mapId)
                continue;
            float const dx = x - start.x;
            float const dy = y - start.y;
            if (dx * dx + dy * dy <= VillageRadius * VillageRadius)
                return true;
        }
        return false;
    }

    // Where an over-levelled newbie-town resident is sent when it has to leave: the nearest capital on its map,
    // or the first capital of the world when its map has none.
    inline CityPoint const* NearestCity(std::uint32_t mapId, float x, float y)
    {
        CityPoint const* best = nullptr;
        float bestDistance = 0.0f;
        for (CityPoint const& city : CITY_POINTS)
        {
            if (city.mapId != mapId)
                continue;
            float const dx = x - city.x;
            float const dy = y - city.y;
            float const distance = dx * dx + dy * dy;
            if (!best || distance < bestDistance)
            {
                best = &city;
                bestDistance = distance;
            }
        }
        return best ? best : &CITY_POINTS[0];
    }
}

#endif
