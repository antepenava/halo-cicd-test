-- liquibase formatted sql
-- changeset HALO:1764328927739 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_e2br3_g_k_device_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_e2br3_g_k_device_pk.sql:null:6fb258317f58a6c9cecb1c978f9b1eff3c634eea:create

create sequence halo.seq_gom_e2br3_g_k_device_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

