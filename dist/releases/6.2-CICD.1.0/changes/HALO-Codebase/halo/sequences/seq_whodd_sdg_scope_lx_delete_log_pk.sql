-- liquibase formatted sql
-- changeset HALO:1764328958876 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_sdg_scope_lx_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_sdg_scope_lx_delete_log_pk.sql:null:9ecb57b97ed31d0626deb7142b3a674a98921ad8:create

create sequence halo.seq_whodd_sdg_scope_lx_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

