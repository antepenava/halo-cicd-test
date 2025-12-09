-- liquibase formatted sql
-- changeset HALO:1764328921868 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gmdn_ct_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gmdn_ct_delete_log_pk.sql:null:770aa8707404327ae2baa7581f5634db5d40e1be:create

create sequence halo.seq_gmdn_ct_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

