alter table halodb.gom_notifications
    add constraint gom_notifications_fk_group
        foreign key ( group_id )
            references halodb.gom_usergroups ( usergroup_id )
        disable;


-- sqlcl_snapshot {"hash":"48ee2149562807e25ffa8c787822178ae9e86014","type":"REF_CONSTRAINT","name":"GOM_NOTIFICATIONS_FK_GROUP","schemaName":"HALODB","sxml":""}