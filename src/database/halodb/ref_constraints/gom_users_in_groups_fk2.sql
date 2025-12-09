alter table halodb.gom_users_in_groups
    add constraint gom_users_in_groups_fk2
        foreign key ( users_in_groups_usergroup_id )
            references halodb.gom_usergroups ( usergroup_id )
            enable novalidate;


-- sqlcl_snapshot {"hash":"9ec046d338cd692d2ec8a55e2dcc66dfee68e32d","type":"REF_CONSTRAINT","name":"GOM_USERS_IN_GROUPS_FK2","schemaName":"HALODB","sxml":""}