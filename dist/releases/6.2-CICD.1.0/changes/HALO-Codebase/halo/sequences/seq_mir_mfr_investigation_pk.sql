-- liquibase formatted sql
-- changeset HALO:1764328942313 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_mfr_investigation_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_mfr_investigation_pk.sql:null:64f5b7877a85ca56baf1d7352d938d18ec61b9af:create

create sequence halo.seq_mir_mfr_investigation_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

