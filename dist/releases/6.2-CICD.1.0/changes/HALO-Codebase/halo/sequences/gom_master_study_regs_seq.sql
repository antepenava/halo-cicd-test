-- liquibase formatted sql
-- changeset HALO:1764328916995 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_master_study_regs_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_master_study_regs_seq.sql:null:bd67a09de3412b291e93ff2eb51c219a636268ea:create

create sequence halo.gom_master_study_regs_seq minvalue 1 maxvalue 9999999999 increment by 1 /* start with n */ nocache noorder nocycle
nokeep noscale global;

