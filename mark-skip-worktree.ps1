#
# Licensed to the Apache Software Foundation (ASF) under one or more
# contributor license agreements.  See the NOTICE file distributed with
# this work for additional information regarding copyright ownership.
# The ASF licenses this file to You under the Apache License, Version 2.0
# (the "License"); you may not use this file except in compliance with
# the License.  You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

# Marks known locally-drifting generated files as skip-worktree, so this
# clone stops showing them as modified. Run from the repository root.
# Local-only: skip-worktree is not shared via git and must be re-applied
# after every fresh clone/checkout.

$files = @(
    "catalog/camel-catalog/src/generated/resources/org/apache/camel/catalog/dataformats/avroJackson.json",
    "catalog/camel-catalog/src/generated/resources/org/apache/camel/catalog/dataformats/jackson.json",
    "catalog/camel-catalog/src/generated/resources/org/apache/camel/catalog/dataformats/jacksonXml.json",
    "catalog/camel-catalog/src/generated/resources/org/apache/camel/catalog/dataformats/protobufJackson.json",
    "catalog/camel-catalog/src/generated/resources/org/apache/camel/catalog/transformers/application-json.json",
    "catalog/camel-catalog/src/generated/resources/org/apache/camel/catalog/transformers/application-x-java-object.json",
    "catalog/camel-catalog/src/generated/resources/org/apache/camel/catalog/transformers/application-x-struct.json",
    "catalog/camel-catalog/src/generated/resources/org/apache/camel/catalog/transformers/avro-x-java-object.json",
    "catalog/camel-catalog/src/generated/resources/org/apache/camel/catalog/transformers/avro-x-struct.json",
    "catalog/camel-catalog/src/generated/resources/org/apache/camel/catalog/transformers/avro-binary.json",
    "catalog/camel-catalog/src/generated/resources/org/apache/camel/catalog/transformers/protobuf-binary.json",
    "catalog/camel-catalog/src/generated/resources/org/apache/camel/catalog/transformers/protobuf-x-struct.json",
    "catalog/camel-catalog/src/generated/resources/org/apache/camel/catalog/transformers/protobuf-x-java-object.json",
    "components/camel-debezium/camel-debezium-oracle/src/generated/java/org/apache/camel/component/debezium/oracle/configuration/OracleConnectorEmbeddedDebeziumConfiguration.java"
)

foreach ($file in $files) {
    if (-not (Test-Path $file)) {
        Write-Warning "Not found, skipping: $file"
        continue
    }
    # clear skip-worktree first: git checkout refuses to touch a path that is
    # already marked skip-worktree, so re-running this script would otherwise fail
    git update-index --no-skip-worktree -- $file
    git checkout -- $file
    git update-index --skip-worktree -- $file
    Write-Host "skip-worktree: $file"
}

Write-Host "`nCurrent skip-worktree files:"
git ls-files -v | Select-String '^S' | ForEach-Object { $_.Line.Substring(2) }
