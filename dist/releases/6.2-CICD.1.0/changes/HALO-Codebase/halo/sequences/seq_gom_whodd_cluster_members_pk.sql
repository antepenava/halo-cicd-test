-- liquibase formatted sql
-- changeset HALO:1764328933360 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_whodd_cluster_members_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_whodd_cluster_members_pk.sql:null:4de6c061f6ba57adb0ecc93209298a4bb15bd35b:create

create sequence halo.seq_gom_whodd_cluster_members_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

