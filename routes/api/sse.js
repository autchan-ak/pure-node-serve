const express = require('express');
const router = express.Router();
const Sse = require('../../controllers/sys_sse.controller');

/**
 * sse 服务
 * @route GET /api/sse
 * @group 系统基础
 */
router.get('/', Sse.init)


module.exports = router;
