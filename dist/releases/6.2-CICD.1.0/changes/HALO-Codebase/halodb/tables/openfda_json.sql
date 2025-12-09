-- liquibase formatted sql
-- changeset HALODB:1764329714645 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\openfda_json.sql
-- sqlcl_snapshot src/database/halodb/tables/openfda_json.sql:null:84dcd821c37f9c959d8f454ab111f811519fc94e:create

create table halodb.openfda_json (
    id         number default halo.openfda_json_seq.nextval not null enable,
    fetched_at timestamp(6) default systimestamp,
    result     clob,
    entity_id  number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

alter table halodb.openfda_json add constraint result_isjson check ( result is json ) enable;

