-- liquibase formatted sql
-- changeset HALO:1764328932805 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_users_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_users_delete_log_pk.sql:null:3c7c3b937dfa582fa47cc72671e0680f5cbece57:create

create sequence halo.seq_gom_users_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

