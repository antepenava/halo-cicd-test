create index halo.idx_gpm_wf_id on
    halodb.gom_process_master ( nvl(master_wf_id, 0) );


-- sqlcl_snapshot {"hash":"8ed83f8fb5995137bd1b3113ad27d6530d69eb57","type":"INDEX","name":"IDX_GPM_WF_ID","schemaName":"HALO","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALO</SCHEMA>\n   <NAME>IDX_GPM_WF_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_PROCESS_MASTER</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>NVL(\"MASTER_WF_ID\",0)</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}