alter table halodb.gom_users
    add constraint gom_user_user_manager_id_fk
        foreign key ( user_manager_id )
            references halodb.gom_users ( user_id )
        enable;


-- sqlcl_snapshot {"hash":"2d92db2c1f3d77950472ba610113e733edfdc71c","type":"REF_CONSTRAINT","name":"GOM_USER_USER_MANAGER_ID_FK","schemaName":"HALODB","sxml":""}