alter table halodb.gom_whodd_cluster_members
    add constraint gom_whodd_cluster_members_cluster_id_fk
        foreign key ( gom_whodd_cluster_id )
            references halodb.gom_whodd_clusters ( gom_whodd_cluster_id )
        enable;


-- sqlcl_snapshot {"hash":"2b2848f5414326a4cae06de156499d245e741deb","type":"REF_CONSTRAINT","name":"GOM_WHODD_CLUSTER_MEMBERS_CLUSTER_ID_FK","schemaName":"HALODB","sxml":""}