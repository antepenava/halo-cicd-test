-- liquibase formatted sql
-- changeset HALO:1764246143866 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_gom_study_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_gom_study_pk.sql:null:6a81656ff8661eefdccb2cfd5cb2930a8754fb85:create

grant select on halo.seq_gom_study_pk to halodb;

