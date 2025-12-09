-- liquibase formatted sql
-- changeset HALO:1764328948645 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_st_admin_route_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_st_admin_route_delete_log_pk.sql:null:76d0ed6b47fa3862528098f44b95da8290450635:create

create sequence halo.seq_mpd_st_admin_route_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

