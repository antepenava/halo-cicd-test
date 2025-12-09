-- liquibase formatted sql
-- changeset HALODB:1764329631535 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_meddra_cluster_members_cluster_id_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_meddra_cluster_members_cluster_id_fk.sql:null:7fb5e93f89cc28dc1761202aa98c6ba98a92c255:create

alter table halodb.gom_meddra_cluster_members
    add constraint gom_meddra_cluster_members_cluster_id_fk
        foreign key ( gom_meddra_cluster_id )
            references halodb.gom_meddra_clusters ( gom_meddra_cluster_id )
        enable;

