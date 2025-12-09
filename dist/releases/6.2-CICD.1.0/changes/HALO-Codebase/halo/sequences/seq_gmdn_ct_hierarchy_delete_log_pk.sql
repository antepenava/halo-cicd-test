-- liquibase formatted sql
-- changeset HALO:1764328921939 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gmdn_ct_hierarchy_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gmdn_ct_hierarchy_delete_log_pk.sql:null:af3b1517366c1bb9a88921bb8c3f5d6d50b3ac78:create

create sequence halo.seq_gmdn_ct_hierarchy_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

