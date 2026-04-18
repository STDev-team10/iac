# Minimal EC2 Terraform

비용을 낮추기 위해 기본값은 단일 `t4g.nano` 인스턴스입니다.

## 사용 방법

### 1. Terraform 설치

로컬에 `terraform` CLI 가 설치되어 있어야 합니다.

### 2. 변수 파일 준비

```bash
cp terraform.tfvars.example terraform.tfvars
```

필요하면 `terraform.tfvars` 값을 수정합니다.

```bash
vi terraform.tfvars
```

예시:

```hcl
aws_region    = "ap-northeast-2"
name          = "low-cost-ec2"
instance_type = "t4g.nano"
```

### 3. 초기화

```bash
terraform init
```

### 4. 실행 계획 확인

```bash
terraform plan
```

### 5. 배포

```bash
terraform apply
```

승인 프롬프트가 나오면 `yes` 를 입력합니다.

### 6. 생성 결과 확인

적용이 끝나면 다음 값이 출력됩니다.

- `instance_id`
- `public_ip`
- `availability_zone`

### 7. 리소스 삭제

더 이상 사용하지 않으면 비용이 계속 발생할 수 있으므로 삭제합니다.

```bash
terraform destroy
```

## 참고

- 기본 리전은 `ap-northeast-2` 입니다.
- 기본 VPC와 첫 번째 서브넷을 재사용합니다.
- 인바운드 포트는 열지 않았습니다. 외부 SSH 접속이 필요하면 보안 그룹 규칙과 키페어를 추가해야 합니다.
- `t4g.nano` 는 ARM 기반이라 x86 전용 이미지/바이너리는 바로 실행되지 않을 수 있습니다.
