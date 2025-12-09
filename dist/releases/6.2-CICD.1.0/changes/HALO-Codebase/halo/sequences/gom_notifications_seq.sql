-- liquibase formatted sql
-- changeset HALO:1764328917099 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_notifications_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_notifications_seq.sql:null:f39ebf0940fdfa2fcccfd08fa672bd908ca2b9ba:create

create sequence halo.gom_notifications_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

