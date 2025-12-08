<?php

namespace Controllers;

/**
 * Admin Access Controller Base Class
 * Restricts access to users with usertipo = 'ADM' only
 */
abstract class AdminController extends PublicController
{
    public function __construct()
    {
        parent::__construct();
        $this->_ensureAuthenticated();
        $this->_ensureAdmin();
    }

    private function _ensureAuthenticated()
    {
        if (!\Utilities\Security::isLogged()) {
            throw new PrivateNoLoggedException();
        }
    }

    private function _ensureAdmin()
    {
        $user = \Utilities\Security::getUser();
        if (!isset($user['usertipo']) || $user['usertipo'] !== 'ADM') {
            throw new PrivateNoAuthException();
        }
    }
}
