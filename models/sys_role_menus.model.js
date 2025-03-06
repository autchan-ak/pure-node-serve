
module.exports = (sequelize, Sequelize) => {
    return sequelize.define("pure_role_menus", {
        role_id: { type: Sequelize.INTEGER, allowNull: false },
        menu_id: { type: Sequelize.INTEGER, allowNull: false },
    }, {
        comment: '角色-菜单关联表',
        timestamps: false,
    });
};
