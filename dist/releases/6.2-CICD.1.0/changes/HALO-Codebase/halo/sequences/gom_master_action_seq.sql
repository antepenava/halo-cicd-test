-- liquibase formatted sql
-- changeset HALO:1764328916830 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_master_action_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_master_action_seq.sql:null:460fe481b26ccd30b597563c00eeb71842f0f25a:create

create sequence halo.gom_master_action_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

