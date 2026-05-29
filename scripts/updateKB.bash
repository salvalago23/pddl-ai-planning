#!/bin/bash
update_type="update_type:"
knowledge="knowledge:"

# REMOVE CONNECTION
update_type="$update_type
- 2";
knowledge="$knowledge
- knowledge_type: 1
  attribute_name: 'es_unido'
  values:
  - {key: '?wp_actual', value: 'wp11'}
  - {key: '?wp_destino', value: 'wp21'}"

echo $update_type
echo $knowledge

rosservice call /rosplan_knowledge_base/update_array "
$update_type
$knowledge";
