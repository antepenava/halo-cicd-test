-- liquibase formatted sql
-- changeset HALO:1764246134175 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_master_study_regs_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_master_study_regs_seq.sql:null:4654a8324004c205aec38bc856525bcef2cdf433:create

grant select on halo.gom_master_study_regs_seq to halodb;

