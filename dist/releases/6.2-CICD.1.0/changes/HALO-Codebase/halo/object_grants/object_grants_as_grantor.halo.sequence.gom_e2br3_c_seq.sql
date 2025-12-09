-- liquibase formatted sql
-- changeset HALO:1764324642544 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_e2br3_c_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_e2br3_c_seq.sql:null:740ccbbcc834913efad9e143b67ef5403e2b69ea:create

grant alter on halo.gom_e2br3_c_seq to halodb;

grant select on halo.gom_e2br3_c_seq to halodb;

-- grant select on halo.gom_e2br3_c_seq to insiferoot;

