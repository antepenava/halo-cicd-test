-- liquibase formatted sql
-- changeset HALO:1764328943397 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_pmcfpmpf_id_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_pmcfpmpf_id_pk.sql:null:0fe2cd83dc8af0139836b2ba6fff4f8788d61409:create

create sequence halo.seq_mir_pmcfpmpf_id_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

