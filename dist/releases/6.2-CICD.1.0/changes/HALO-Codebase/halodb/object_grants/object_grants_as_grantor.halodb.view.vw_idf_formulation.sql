-- liquibase formatted sql
-- changeset HALODB:1764246587043 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_idf_formulation.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_idf_formulation.sql:null:44673b7ebb7d113a423f7cd61982e457b086bfcd:create

grant delete on halodb.vw_idf_formulation to halo;

grant insert on halodb.vw_idf_formulation to halo;

grant select on halodb.vw_idf_formulation to halo with grant option;

grant select on halodb.vw_idf_formulation to interface_datamart with grant option;

grant update on halodb.vw_idf_formulation to halo;

