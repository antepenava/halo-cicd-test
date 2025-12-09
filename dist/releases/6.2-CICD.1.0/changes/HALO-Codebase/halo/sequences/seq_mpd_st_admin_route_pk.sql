-- liquibase formatted sql
-- changeset HALO:1764328948702 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_st_admin_route_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_st_admin_route_pk.sql:null:aaa7c5d0d22e970c79d4e663e811ca999f510ec3:create

create sequence halo.seq_mpd_st_admin_route_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

