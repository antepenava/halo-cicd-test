-- liquibase formatted sql
-- changeset HALO:1764246141914 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_gom_kpi_data_org_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_gom_kpi_data_org_pk.sql:null:05de9734624baf9d0bed35c3489967cc75538c06:create

grant select on halo.seq_gom_kpi_data_org_pk to halodb;

