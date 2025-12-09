-- liquibase formatted sql
-- changeset HALODB:1764329703895 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mir_similar_incidents_period.sql
-- sqlcl_snapshot src/database/halodb/tables/mir_similar_incidents_period.sql:null:d6df2fdfaef84f0f7c1c2e6090a6fdc3b557ca0f:create

create table halodb.mir_similar_incidents_period (
    mir_similar_incidents_period_id      number default halo.seq_mir_similar_incidents_period_pk.nextval not null enable,
    start_date                           date,
    end_date                             date,
    country_sim_inc                      number(*, 0),
    eea_ch_tr_sim_inc                    number(*, 0),
    world_sim_inc                        number(*, 0),
    country_sim_dev                      number(*, 0),
    eea_ch_tr_sim_dev                    number(*, 0),
    world_sim_dev                        number(*, 0),
    mir_similar_incidents_period_type_id number,
    master_id                            number not null enable,
    revision                             number not null enable,
    created_date                         timestamp(6) default current_timestamp not null enable,
    last_modified_date                   timestamp(6) default current_timestamp not null enable,
    entity_id                            number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.pk_mir_similar_incidents_period on
    halodb.mir_similar_incidents_period (
        mir_similar_incidents_period_id
    );

alter table halodb.mir_similar_incidents_period
    add constraint pk_mir_similar_incidents_period
        primary key ( mir_similar_incidents_period_id )
            using index halodb.pk_mir_similar_incidents_period enable;

