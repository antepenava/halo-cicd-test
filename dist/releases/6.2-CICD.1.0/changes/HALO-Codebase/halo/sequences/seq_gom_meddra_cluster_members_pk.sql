-- liquibase formatted sql
-- changeset HALO:1764328929710 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_meddra_cluster_members_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_meddra_cluster_members_pk.sql:null:ba05afac49eff878ce72620b371c86f01cd81920:create

create sequence halo.seq_gom_meddra_cluster_members_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

