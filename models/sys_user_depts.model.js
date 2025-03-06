
module.exports = (sequelize, Sequelize) => {
    return sequelize.define("pure_user_depts", {
        user_id: { type: Sequelize.INTEGER, allowNull: false },
        dept_id: { type: Sequelize.INTEGER, allowNull: false }
    }, {
        comment: '用户-部门关联表',
        timestamps: false,
    });
};
