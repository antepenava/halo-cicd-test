-- liquibase formatted sql
-- changeset HALO:1764246160699 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.view.vw_lk_adr_drug_characterisation.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.view.vw_lk_adr_drug_characterisation.sql:null:a03923a5d4d6cc5fd73d005d1ab0badf569675e4:create

grant select on halo.vw_lk_adr_drug_characterisation to interface_datamart;

