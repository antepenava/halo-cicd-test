alter table halodb.gom_meddra_cluster_members
    add constraint gom_meddra_cluster_members_cluster_id_fk
        foreign key ( gom_meddra_cluster_id )
            references halodb.gom_meddra_clusters ( gom_meddra_cluster_id )
        enable;


-- sqlcl_snapshot {"hash":"7fb5e93f89cc28dc1761202aa98c6ba98a92c255","type":"REF_CONSTRAINT","name":"GOM_MEDDRA_CLUSTER_MEMBERS_CLUSTER_ID_FK","schemaName":"HALODB","sxml":""}