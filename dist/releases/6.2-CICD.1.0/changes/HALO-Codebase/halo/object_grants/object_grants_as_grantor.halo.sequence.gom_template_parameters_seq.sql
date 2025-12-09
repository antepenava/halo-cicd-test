-- liquibase formatted sql
-- changeset HALO:1764324645795 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_template_parameters_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_template_parameters_seq.sql:null:98b2e55f5bf25cd35f0a0fe911694599d835d65e:create

grant alter on halo.gom_template_parameters_seq to halodb;

grant select on halo.gom_template_parameters_seq to halodb;

-- grant select on halo.gom_template_parameters_seq to insiferoot;

