-- liquibase formatted sql
-- changeset HALO:1764328956351 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_thg_grp_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_thg_grp_delete_log_pk.sql:null:19a8367c2a6d06b2a3f0355add03716aeed007ef:create

create sequence halo.seq_whodd_c_thg_grp_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 noorder nocycle nokeep noscale global;

