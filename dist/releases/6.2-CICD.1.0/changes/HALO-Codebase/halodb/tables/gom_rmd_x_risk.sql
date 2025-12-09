-- liquibase formatted sql
-- changeset HALODB:1764329670010 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_rmd_x_risk.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_rmd_x_risk.sql:null:ee41eaa3e7f05499738cb09f7124ba0472e34ede:create

create table halodb.gom_rmd_x_risk (
    rxr_id             number default halo.gom_rmd_x_risk_seq.nextval,
    rxr_rmdid          number,
    rxr_riskid         number,
    risk_revision      number default 1 not null enable,
    rmd_revision       number default 1 not null enable,
    last_modified_date timestamp(6) default current_timestamp,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

create unique index halodb.gom_rmd_x_risk_pk on
    halodb.gom_rmd_x_risk (
        rxr_id
    );

alter table halodb.gom_rmd_x_risk
    add constraint gom_rmd_x_risk_pk
        primary key ( rxr_id )
            using index halodb.gom_rmd_x_risk_pk enable;

