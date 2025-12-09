-- liquibase formatted sql
-- changeset HALO:1764328941124 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_device_info_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_device_info_pk.sql:null:b7433efed7731bb1dbad24957a414332c4e0d6de:create

create sequence halo.seq_mir_device_info_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

