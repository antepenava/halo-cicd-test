-- liquibase formatted sql
-- changeset HALO:1764246141946 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_gom_kpi_data_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_gom_kpi_data_pk.sql:null:a6e27c57b24c1a26926e8edf9785c0bd0cc139ce:create

grant select on halo.seq_gom_kpi_data_pk to halodb;

