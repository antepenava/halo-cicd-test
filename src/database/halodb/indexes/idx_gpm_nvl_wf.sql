create index halodb.idx_gpm_nvl_wf on
    halodb.gom_process_master ( nvl(master_wf_id, 1) );


-- sqlcl_snapshot {"hash":"a05be394a6e826375ad40362e12cf15207e53d7c","type":"INDEX","name":"IDX_GPM_NVL_WF","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GPM_NVL_WF</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_PROCESS_MASTER</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>NVL(\"MASTER_WF_ID\",1)</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}