create materialized view halodb.gom_kpi_data_tasks_org (
    entity_id,
    process,
    process_id,
    task,
    task_id,
    orgentity_id,
    kpi_low,
    kpi_high,
    orgentity,
    allinstances,
    ok_pct,
    css,
    notok,
    wf_id
) build immediate using index
    refresh force
    on demand
    using enforced constraints
    disable on query computation
    disable query rewrite
as
    select
        entity_id,
        process,
        process_id,
        task,
        task_id,
        orgentity_id,
        kpi_low,
        kpi_high,
        orgentity,
        allinstances,
        ok_pct,
        case
            when ok_pct < kpi_low  then
                'data-style="background-color:darkred;color:white;text-align:center;"'
            when ok_pct < kpi_high then
                'data-style="background-color:orange;color:white;text-align:center;"'
            else
                'data-style="background-color:green;color:white;text-align:center;"'
        end css,
        notok,
        wf_id
    from
        (
            select
                main.entity_id,
                main.process,
                main.task,
                main.task_id,
                main.kpi_low,
                main.kpi_high,
                main.orgentity,
                main.allinstances,
                notok.val                                                                notok,
                main.process_id                                                          process_id,
                main.orgentity_id                                                        orgentity_id,
                round((main.allinstances - nvl(notok.val, 0)) / main.allinstances * 100) ok_pct,
                main.wf_id                                                               wf_id
            from
                (
                    select
                        gi.entity_id,
                        gw.wf_name                             process,
                        nvl(gt.wf_task_kpi_low, gw.wf_kpi_low) kpi_low,
                        nvl(wf_task_kpi_high, gw.wf_kpi_high)  kpi_high,
                        orgentity.orgentity,
                        orgentity.orgentity_id,
                        count(*)                               allinstances,
                        gw.wf_coreprocess                      process_id,
                        gt.wf_task_name                        task,
                        gt.wf_task_id                          task_id,
                        gw.wf_id                               wf_id
                    from
                             gom_wf_task_instance gi
                        join gom_wf_tasks gt on gt.wf_task_id = gi.wf_task_instance_taskid
                        join gom_wf       gw on gw.wf_id = gi.wf_id
                        join gom_process_master gm
                        join (
                            select
                                gm.master_title orgentity,
                                gm.master_id    orgentity_id
                            from
                                     gom_process_master gm
                                join gom_orgentities go on go.orgentities_id = gm.master_id
                                                           and go.current_revision = 1
                            where
                                gm.master_wf_id in ( 83, 1282 )
                                and gm.current_revision = 1
                                and nvl(gm.master_deactivated, 0) = 0
                                and nvl(go.orgentities_rep_destination, 0) = 0
                        )            orgentity on orgentity.orgentity_id = gm.master_orgentity_id on gm.master_id = gi.wf_task_processrecordid
                                                                                          and gm.revision = gi.process_record_revision
                    where
                            gi.wf_task_instance_completed = 1
                        and gi.wf_task_instance_completedtime > current_date - 31
                    group by
                        gi.entity_id,
                        gw.wf_name,
                        nvl(gt.wf_task_kpi_low, gw.wf_kpi_low),
                        nvl(wf_task_kpi_high, gw.wf_kpi_high),
                        orgentity.orgentity,
                        orgentity.orgentity_id,
                        gw.wf_coreprocess,
                        gt.wf_task_name,
                        gt.wf_task_id,
                        gw.wf_id
                ) main
                left join (
                    select
                        gi.entity_id,
                        gw.wf_name      process,
                        orgentity.orgentity,
                        gt.wf_task_name task,
                        gt.wf_task_id   task_id,
                        count(*)        val
                    from
                             gom_wf_task_instance gi
                        join gom_wf       gw on gw.wf_id = gi.wf_id
                        join gom_wf_tasks gt on gt.wf_task_id = gi.wf_task_instance_taskid
                        join gom_process_master gm
                        join (
                            select
                                gm.master_title orgentity,
                                gm.master_id    orgentity_id
                            from
                                     gom_process_master gm
                                join gom_orgentities go on go.orgentities_id = gm.master_id
                                                           and go.current_revision = 1
                            where
                                gm.master_wf_id in ( 83, 1282 )
                                and gm.current_revision = 1
                                and nvl(gm.master_deactivated, 0) = 0
                                and nvl(go.orgentities_rep_destination, 0) = 0
                        )            orgentity on orgentity.orgentity_id = gm.master_orgentity_id on gm.master_id = gi.wf_task_processrecordid
                                                                                          and gm.revision = gi.process_record_revision
                    where
                        ( gi.wf_task_instance_completedlate = 1
                          or gi.wf_task_instance_routedback = 1 )
                        and gi.wf_task_instance_completedtime > current_date - 31
                    group by
                        gi.entity_id,
                        gw.wf_name,
                        orgentity.orgentity,
                        gt.wf_task_name,
                        gt.wf_task_id
                ) notok on notok.entity_id = main.entity_id
                           and notok.process = main.process
                           and notok.orgentity = main.orgentity
                           and notok.task_id = main.task_id
        );


-- sqlcl_snapshot {"hash":"9981f1d7f0d303ab05f306fe3baa84a8ccaa890e","type":"MATERIALIZED_VIEW","name":"GOM_KPI_DATA_TASKS_ORG","schemaName":"HALODB","sxml":"\n  <MATERIALIZED_VIEW xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>GOM_KPI_DATA_TASKS_ORG</NAME>\n   <COL_LIST>\n      <COL_LIST_ITEM>\n         <NAME>ENTITY_ID</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>PROCESS</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>PROCESS_ID</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>TASK</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>TASK_ID</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>ORGENTITY_ID</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>KPI_LOW</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>KPI_HIGH</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>ORGENTITY</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>ALLINSTANCES</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>OK_PCT</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>CSS</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>NOTOK</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>WF_ID</NAME>\n      </COL_LIST_ITEM>\n   </COL_LIST>\n   <DEFAULT_COLLATION>USING_NLS_COMP</DEFAULT_COLLATION>\n   <PHYSICAL_PROPERTIES>\n      <HEAP_TABLE></HEAP_TABLE>\n   </PHYSICAL_PROPERTIES>\n   <BUILD>IMMEDIATE</BUILD>\n   <REFRESH>\n      <LOCAL_ROLLBACK_SEGMENT>\n         <DEFAULT></DEFAULT>\n      </LOCAL_ROLLBACK_SEGMENT>\n      <CONSTRAINTS>ENFORCED</CONSTRAINTS>\n   </REFRESH>\n   \n</MATERIALIZED_VIEW>"}