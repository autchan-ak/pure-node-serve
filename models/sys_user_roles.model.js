
module.exports = (sequelize, Sequelize) => {
    return sequelize.define("pure_user_roles", {
        user_id: { type: Sequelize.INTEGER, allowNull: false },
        role_id: { type: Sequelize.INTEGER, allowNull: false }
    }, {
        comment: '用户-角色关联表',
        timestamps: false,
    });
};
