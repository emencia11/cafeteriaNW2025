<?php

namespace Utilities;

class Nav
{
    public static function setPublicNavContext()
    {
        $tmpNAVIGATION = Context::getContextByKey("PUBLIC_NAVIGATION");
        if ($tmpNAVIGATION === "") {
            $navigationData = self::getNavFromJson()["public"];
            $saveToSession = intval(Context::getContextByKey("DEVELOPMENT")) !== 1;
            Context::setContext("PUBLIC_NAVIGATION", $navigationData, $saveToSession);
        }
    }
    public static function setNavContext()
    {
        // Force rebuild if user is not logged in to prevent stale cached menu
        if (!Security::isLogged()) {
            self::invalidateNavData();
        }
        $tmpNAVIGATION = Context::getContextByKey("NAVIGATION");
        if ($tmpNAVIGATION === "") {
            $tmpNAVIGATION = [];
            $userID = Security::getUserId();
            $user = Security::getUser();
            $userTipo = isset($user['usertipo']) ? $user['usertipo'] : '';
            $navJson = self::getNavFromJson();
            
            // Add private navigation entries
            $navigationData = $navJson["private"] ?? [];
            foreach ($navigationData as $navEntry) {
                if (Security::isAuthorized($userID, $navEntry["id"], 'MNU')) {
                    $tmpNAVIGATION[] = $navEntry;
                }
            }
            
            // Add admin navigation if user is ADM
            if ($userTipo === 'ADM' && isset($navJson["admin"])) {
                $adminData = $navJson["admin"];
                foreach ($adminData as $adminEntry) {
                    $tmpNAVIGATION[] = $adminEntry;
                }
            }
            
            $saveToSession = intval(Context::getContextByKey("DEVELOPMENT")) !== 1;
            Context::setContext("NAVIGATION", $tmpNAVIGATION, $saveToSession);
        }
    }

    public static function invalidateNavData()
    {
        Context::removeContextByKey("NAVIGATION_DATA");
        Context::removeContextByKey("NAVIGATION");
        Context::removeContextByKey("PUBLIC_NAVIGATION");
    }

    private static function getNavFromJson()
    {
        $jsonContent = Context::getContextByKey("NAVIGATION_DATA");
        if ($jsonContent === "") {
            $filePath = 'nav.config.json';
            if (!file_exists($filePath)) {
                throw new \Exception(sprintf('%s does not exist', $filePath));
            }
            if (!is_readable($filePath)) {
                throw new \Exception(sprintf('%s file is not readable', $filePath));
            }
            $jsonContent = file_get_contents($filePath);
            $saveToSession = intval(Context::getContextByKey("DEVELOPMENT")) !== 1;
            Context::setContext("NAVIGATION_DATA", $jsonContent, $saveToSession);
        }
        $jsonData = json_decode($jsonContent, true);
        return $jsonData;
    }

    private function __construct()
    {
    }
    private function __clone()
    {
    }
}
