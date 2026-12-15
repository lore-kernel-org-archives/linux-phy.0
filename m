Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E35AD606A32F
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 18:51:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vleEAFlg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b3vCsuJE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LVIC8Tbd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xFcNyBfGMP8O/One7zoYvoeyQwJ+TNLJYx9ci4k62Vw=; b=vleEAFlgLSahuuoKjA00NQ3vq6
	pH7BTQ5YqqFdxuf7ymz1V/wGWM3sc+4huEajYm6Yj3f2bxMqvHCtN65+nhS5JdHkuUAXrVzIECRoz
	8WFPQCCwb6SZThR8EJBGDv9M5regV5KSvvhTOydEt2y7V5P8dtzHrrJjImUf0to3v4vDlwKM7wcN8
	7WqGAZwEy9iu5Zqr3r4dCAn/BENFYJvAekGAaNI+2Tun8NzOmnVk28TeZmhIO8SIiUkPZ9npcPKBM
	C8T4BhlCz/ee70wmb8PM7yyQTHEiNmDlUjNH4nsdeHanzEmKdr46nbBOVgqa9Uck7QYhfDq0axnnv
	jg87urnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXcx-0000000BPIv-2he5;
	Tue, 15 Dec 2026 18:51:55 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXct-0000000BPGh-2S1Q
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 18:51:52 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwMIE1407066
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 18:51:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bSMEUtEHZHKVHkGl3/ggDXNXPk2+/7wuQ7BCB6W+qWc=; b=b3vCsuJEmI2+aajC
	ljVNjAC2GWM5vs0wC0urx6UTdyIjbkpuhzMxRTk8tMpHGB24uh0Ec1pJdLwgbLkA
	Cr7ARo3WqoMYR56DG5Pp1B91X9CsS+pinojgdF3AG4BrM3iylbuKucJHh3IczZUj
	jjdDB5ghx0cBzPYAYjqsvXP5G0D31UiNgslgek9sVnVGerIiSuPEg0jWI4RQ27Ru
	OEnc8GqWOucBDFPjHiW/MEBRJDr7rLHGfMIcj5OCT0ShNnth2HWjrQxlv1LgBvR9
	QucIr3KscbkNY8drQU5LqS24BLKd7rWj7mJCc2vpJhvMDtHMG5LEdBdZqyefUYqa
	N9SghQ==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0bdpe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 18:51:51 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921df40991cso14066106d6.3
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 10:51:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360710; x=1797965510; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bSMEUtEHZHKVHkGl3/ggDXNXPk2+/7wuQ7BCB6W+qWc=;
        b=LVIC8TbdcxZHMDtQzc8CWbugTg4ZCwRbvfRSaKlLyXVHtzTk+mHKkBE0KP/4Hr5kYa
         g0QXbonYsoQPyr+xa+5cIPXcX8x9wEFAdrUNeMNKtgiidLD3+sCJiRAJPfhcCffLvW9C
         6POrtlA8THBfwi7keaIYoql5wpq8X5AgScFfoXls2kqJBbCZiFaO4mhr7nUo9EirBv6d
         gEm5NF5NG82fN2xGvlAbGeMXG9WGfRcpJ4tZG2UL7sG0YfhySIK15xAjo3oaGRgMAo4a
         UiK0UdXDzDk71o0JUFTQia3mz6NiCLL4z0ExDMhkxbZx2efi+fzIrzjgR2XtdX3w3Zfu
         Bjfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360710; x=1797965510;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bSMEUtEHZHKVHkGl3/ggDXNXPk2+/7wuQ7BCB6W+qWc=;
        b=0OIhvfxSqyydYolU0xju/Qk86qcAYSRedMB78impYwUldPQRK5iNc7UCKUyEKifS/0
         KChTX2cLTI7US94wOMVXRwPnTCK1O+t3+nV9Mk7PS1mrhI7edm9DhLIBVDXhyHmqnjcI
         pf5vZEId/jTk6lJKxEYB4dUJFYimtMOeBNVwBJ1k3VWu9MWYbuCo8AJ5Ddd/ty1Q3W6C
         hAEfcmWPzBSshYm00jbGqyuEBqdyicTXRtlMFuqH3IbuNuBKT7NOqr6qpDnCUu/VnwO1
         7FsHzmuhYEflV+Pzp/SZT7IpVt2gjS0i16bE/bHHJGhA1KbM413aMT+IT6Vo3Hk5z7t1
         IgGQ==
X-Forwarded-Encrypted: i=1; AL+hErHgdKLZGa2QHQNFFdDopMb4GTPIH8KL7e9Xj0MGzCP9HSEjkFUxUzAXJ2nSajTBrDaKCWGCiUpkoxU=@lists.infradead.org
X-Gm-Message-State: AB4q+uF7dhH4Pl7lF147u3hySw475+LGkWa2v+z10Cbq4tnkwgXy1bKJ
	FSdpiBUPM1o60B5uC9gDwUKP8WKurB+pGLtNGy5yujnRiyYIbyPSckTt+akiMHFBmNtnE7DMPZo
	iLvwcBapsAvglDkSk4wZL3Y3DJw/kWfUppF7g/NDW8Lxg+efI3Ixr5U96BtR/+CHb5cPH
X-Gm-Gg: AZFdTZcnqfYbUTC6imVfAcSx2Qp0FnYeruoIb4XgWfclaA1/IzqU0LmAN6q1LNWIvsv
	k795uwbYm71HPBxP3g9tE1Ci9hXhOqAPf2j4Z6zWk990MvpTZNFJnZhM4TPjTfcjMEE4Gthq+Op
	ljjetuTMt9i+LtgrQEqsp4CzmhsP9qVovnDAHlmFp/5wLlrKR/Qd+oRuonbzgZlZNsMjXCZm+CA
	TAS8JJ3s47v4SOyCm8zIedE/7DKn1xfKO9NELvNE815hx5au6L5W8RXzZIj2sWLCNbqNMzxjIFi
	7cdEysnTUiLDDWcNWNe48PSnCVA2WNDZNh14Q1yCLCBaFPvUX9EKQHR02IGzic5ouOeWWHZPilq
	pM9Uuuc9SFEktn7D1j+VbYi5bn6Qsetm7+d7aluYhER7EXLLkbCIK+7ueI9I6FtE2pnP5hzhDfY
	+3dLfdadaH9nrzGxG1y625M5EHl6ZdU6KrQE6Q/vXIktDlBGS+Z9pd+/duDVq6E6gw1/l16YZt
X-Received: by 2002:ac8:59d1:0:b0:533:438a:2aa9 with SMTP id d75a77b69052e-5603dd159aemr5797191cf.61.1797360709960;
        Tue, 15 Dec 2026 10:51:49 -0800 (PST)
X-Received: by 2002:ac8:59d1:0:b0:533:438a:2aa9 with SMTP id d75a77b69052e-5603dd159aemr5796621cf.61.1797360709449;
        Tue, 15 Dec 2026 10:51:49 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54046a6c0sm647788e87.81.2026.12.15.10.51.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:51:47 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:51:39 +0200
Subject: [PATCH v2 2/8] dt-bindings: clock: qcom,gcc-msm8974: allow a power
 domain
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261215-msm8974-usb-hsic-v2-2-f0ecf46d43bb@oss.qualcomm.com>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1102;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=T3Q4UzrBWATEwGqI/fNhi7I7WbtxK2ZrYcEfdqEhk6M=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIYw8KdsVewaJncqGXSx/ZPegOhPH9uGCFEmOF
 +Kz6B/QI1KJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayGMPAAKCRCLPIo+Aiko
 1T2aB/43sB0U/KcSkV5VtvrhNjX+KO71WpzTFWUayI8FVgWJwhPNwl8TDLT/WV/697FMP+yXgbm
 kqYiVbje8PqfIoY5gPkNFKrnJe7Pbt8HEnaUAg0OkYt9sQ7pjZgVnTRhzTyAoYDNSTr8QRZA/8M
 0wa1NGcsLYE+3KjjSCUz6nkAQFQ1SOaluJc1W3joqLeyMdOYYfcUFYuOdMKPA1+kw6W7QSXqpN1
 7L3DNS4eo953nTQGj2P9OL1ddTQqyLzZdxDyEqcz1uP6PaM8IOFJ0sPCRodVZ1kEuw849jasydz
 y45227Epzch8TbJ340ta1J5q8WyV5MQlIC7a75DeM2NH1AFq
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX53vObzI+ykgA
 Ju7utwamicO/hSCMhXBRj4zzZb2ZkK6s4QR97vfa/H++mamL11vBbFSe/OtYqLEnulBjCSqHOf5
 LZUhELV+7NNxcO/JbzSsvA3oHxKau0vboLb4+uBLQtsv3SH9SzcU0lq7aBmCd4iN4U9oaiaUMNL
 Ot/7hEwLKDL1IguDw1CGIW+MfvH/rNiIVjiiLtTSq9T4zjGi1McVecOexu+LGeM5S4R1lYl5vjO
 DqHmCR6HDyGFaAa/yx2BoEU5C7/yGD5Z9wvGK7zh7QFLa0oZc8JKfcYzq9cpIg1USEzl9wX8Kkv
 M7iC28auWWRjEkExIUEfTQHdsJ77IE3+jyHgYK3fYd/TU4R1UD9fCpSW32/pwFVjcyLStExuj/I
 uCVfqIleJPiZrpsTb8aUEZYgx50usMEjTnM1FkUxQGhvk77gYaZM+DL6xYeIySuc1aagmGoRZzo
 ubH8228m8t0SU5jBOAA==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b218c47 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=N-hMMUalJ19u-V0iceUA:9 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX7dG5+hu6aVpe
 y8i275kh5V5eZHYvhJXKZ+mNZdEgEmQmu2/B2YHeujwFLWsMXhgYsS9DMkTCcFMsJksrOPMKetr
 R/3wb4JytI5nKF+9KSmk7GjteHr95K4=
X-Proofpoint-ORIG-GUID: 7lOk8B5A0ebaR4H_dcy52nJxtlufZP8D
X-Proofpoint-GUID: 7lOk8B5A0ebaR4H_dcy52nJxtlufZP8D
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150075
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_105151_648413_8606E3C9 
X-CRM114-Status: GOOD (  11.95  )
X-Spam-Score: -2.8 (--)
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The GDSCs of this clock controller sit in the VDDCX power domain:
consumers of the GDSCs express corner requirements (the HSIC USB
controller requires nominal or above) that must be translated into
CX votes. Allow describing the CX power domain on the clock
controller so the GDSCs become its subdomains.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/clock/qcom,gcc-msm8974.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,gcc-msm8974.yaml b/Documentation/devicetree/bindings/clock/qcom,gcc-msm8974.yaml
index 378dfe7854ac..7a305c6298ac 100644
--- a/Documentation/devicetree/bindings/clock/qcom,gcc-msm8974.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,gcc-msm8974.yaml
@@ -39,6 +39,11 @@ properties:
       - const: xo
       - const: sleep_clk
 
+  power-domains:
+    maxItems: 1
+    description:
+      The CX power domain the GDSCs of this clock controller depend on.
+
 required:
   - compatible
   - '#power-domain-cells'

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
