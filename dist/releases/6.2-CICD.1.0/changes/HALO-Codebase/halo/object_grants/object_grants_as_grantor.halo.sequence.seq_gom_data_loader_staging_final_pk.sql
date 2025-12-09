-- liquibase formatted sql
-- changeset HALO:1764246139336 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_gom_data_loader_staging_final_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_gom_data_loader_staging_final_pk.sql:null:bfa77ca2dead6b1a4ab94f4477a4b8bfe56d8bcc:create

grant select on halo.seq_gom_data_loader_staging_final_pk to halodb;

