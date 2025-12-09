-- liquibase formatted sql
-- changeset HALO:1764324641243 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_agreement_x_org_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_agreement_x_org_seq.sql:null:c2b74f4543238ecce462a52c18608e636165f6ed:create

grant alter on halo.gom_agreement_x_org_seq to halodb;

grant select on halo.gom_agreement_x_org_seq to halodb;

-- grant select on halo.gom_agreement_x_org_seq to insiferoot;

