const express = require('express');
const router = express.Router();
const Logs = require("../../../controllers/sys_logs.controller");


/**
 * 测试
 * @route GET /api/public/test
 * @group 系统基础
 */
router.get('/', Logs.system)


module.exports = router;
