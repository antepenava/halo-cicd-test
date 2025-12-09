-- liquibase formatted sql
-- changeset HALODB:1764329633778 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_whodd_cluster_members_cluster_id_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_whodd_cluster_members_cluster_id_fk.sql:null:2b2848f5414326a4cae06de156499d245e741deb:create

alter table halodb.gom_whodd_cluster_members
    add constraint gom_whodd_cluster_members_cluster_id_fk
        foreign key ( gom_whodd_cluster_id )
            references halodb.gom_whodd_clusters ( gom_whodd_cluster_id )
        enable;

