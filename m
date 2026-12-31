Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52528606A697
	for <linux-phy@archiver.kernel.org>; Thu, 31 Dec 2026 15:20:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k69sSjVv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n3pgh4aQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b1JsRK2a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uPbSiHuZrbHVGrSCOSOa3GN6RTfc4KJvJ7uN52eij6Q=; b=k69sSjVv40pXovPZIF7iM2OqSo
	cgRJ1TRQmLmnjLeQaMK4ELcCFQk0G+UDq+yZijiZ1prof0y+L7hyS4SERwtoijOfgePLa5R9wJhf/
	IwVgEPsA79WCXt5L1qlt8KirF/led3gkPPOBYiIO7dU9fVnaC1rb8JakO6AawfdWHaF48smvL8ArR
	E4L543zJ/bYow00uMRFs3tUiwxYp1SadUaSjVokVds/vVH83cAp/2ODlOyCk77C3FNLAr59cFMa+3
	CB4c9kjcV7zhowFopMk1D3U5S/6I39f+MasulOMtV68o5/M7ANS0pfgRKwrMSR3komfvtZIq6KkVk
	rwR5ZnXg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjHxJ-00000000FNp-4C7B;
	Thu, 31 Dec 2026 15:20:42 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjHxH-00000000FMb-1o2S
	for linux-phy@lists.infradead.org;
	Thu, 31 Dec 2026 15:20:40 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCftF53144126
	for <linux-phy@lists.infradead.org>; Thu, 31 Dec 2026 15:20:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6gvtt1Or2hVWVXiXqPGoS1ErataHQH9ZQIbTy2LEfzU=; b=n3pgh4aQbw0ZvqtV
	peDGPN2OsAktqinsMZ5bHurI2KuRMnEV0OTQkF9ySeChz0y/Gp8sYa0wpytooIYK
	NhW11aRDQ7zBhVUnwv794tMbnAr7kr3opmxfoiZcfmsy73sN21wETY8oiVevFHMF
	dQTJ0Q3uJ5caAe4Lrh8S0SweNsqc5M82y7sB39Ffgk0xpA2D1hRwzFIzo7cnatgX
	4cV+OzzM+mEvWbdakBXon7VGc0+CsmdXB+3mxruE4GGkjtbr0J2vqZf0BBZdWULU
	8APIuPqphgnsI59BECvYUZ4ZWBx76ic7HMMy0tTO48/wAKuyKREhmG0gldjuNMCd
	iE8s9Q==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m6u6uk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 31 Dec 2026 15:20:38 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-95266775625so1596397985a.2
        for <linux-phy@lists.infradead.org>; Thu, 31 Dec 2026 07:20:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798730438; x=1799335238; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6gvtt1Or2hVWVXiXqPGoS1ErataHQH9ZQIbTy2LEfzU=;
        b=b1JsRK2aNqnO8gK/fJGPXGkBV9jJIQkiLC25anZ7tiSsFEK1exufLP6u2U+2ZSY1mQ
         cL/vSnZJ4pVrC2Nn+hHnbpVFn64x3LxQUgSFyXflWtjcWEU/TZSQJg8x40x56HW/TIez
         6WxoLaoRFdt0ZT9ZUWJJeVBBZR0PG62KY5HZCkT3tSyZ+8W93AND+PhFAlfhKUxt3eRL
         5DteTME/L9ly2WYqHM9yJr8fe/t+WKbyGLUtBIRmAmqS/PfY7YDcz9RLZhE0Iz/gWhHl
         uAkFqmkSCEbap0p53Iumk0TBi+5BEuURH68OtS79P7v8K5Y25f4r6Ur6SAjan7aJMeCP
         H4HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798730438; x=1799335238;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6gvtt1Or2hVWVXiXqPGoS1ErataHQH9ZQIbTy2LEfzU=;
        b=1xq2/Q+YDILQBrxBUBrvfegfgbExzu2c/EJ/pY2faRFcEkQgmPYSyrPNX1dIlbjoPN
         hysr9YVISvcROYDRkFycZWffjkJh1uzuzRK//BDi3fUAUebe67HZP59jzkfSccRvFqVB
         42ArVh6BTpay39GkjIPoklehi/lqBpTsfcoRVaRCB1kIlWC3E6x9aGL24KUyQo3+9OM8
         Y6BH9EPNWwuc0CtkvuVMBFw+4jwGUhk7r/8iO7d+QZiFHSJ+VRUjXCZOMjYN9jRrEQNx
         IrbYMrxutG4/9goZi/aDbOr1p2QAZoDjvCDH8M1lpHpyZhT7D4JzJtxpvJQ5pgyLXowk
         En1Q==
X-Forwarded-Encrypted: i=1; AL+hErGHFOUof6j99CFc9FvhxfVRK47OaWVkZVn+3mQ8CqllGDFQk73VrCDIHlMOE/ZPjEhUYqW3cYbdlDk=@lists.infradead.org
X-Gm-Message-State: AB4q+uG3Lq+b8cm8mvuFtkeg8Q1fjcyfbBHjJT6vCc0sQ8fp0kTXXQdj
	L0Ilmp77g32rxbBRHcCSsxY7O4sQO9NGHNaiyUVJeyawC9zUEP42GvLdF1D6PiersYj49swPhKF
	tLo+fnofCm4Pjl8Ogz8f344P+l+QHfu4T/4E/BuDdAH1lvbCHzVU/4v5ordIzCvk1VPaN
X-Gm-Gg: AZFdTZe3tnux41kwVXevSo/sK+POdHE3qEF4tfgJmjkKB5OzGhh/MYTC29Ay2m2AxnG
	FOHBbTqgs5GNkj0Jj2xtlemG/SjBtOp/Uh7xi26HZuQhtsfc8cZoewtpyGukr2XyFe39GxovMgS
	v3S8g1Kc+Pw7TTdaU0nS4JTe2AHPgplwcyWssAPnd/E9pcbFWUAJjobLJVDnl5KhEs9eUODF/N/
	l6gkGTGYdSR0vY5TzrhpxR9cIX9fe8Rwg3TGUhrwzxTZjiHaExrt75JukUg7wmGTTuyq6y4foNv
	U3i2veLit/AlsLADiP7dRZ/223NsuCWOkZL6X2GappEuQb2hzzBugbQTZmCqHiBIg349m0N9M9G
	7J+xnuFC2mhVqiIiSx0VU+AsFtR+B0AKmj71LWHWJ8igUTJAPOqBrChqzRB1qm/2ZsnVl6zbQr9
	V4Gfznf1hQdFqDZNTPskMyUJjLwG36Jun0ccIa6B/bP6ledbzzuB007qwXIiuipzEqQhU37Gxe
X-Received: by 2002:a05:620a:4409:b0:94e:49e3:6df5 with SMTP id af79cd13be357-9562c5d0e91mr5046722185a.67.1798730437758;
        Thu, 31 Dec 2026 07:20:37 -0800 (PST)
X-Received: by 2002:a05:620a:4409:b0:94e:49e3:6df5 with SMTP id af79cd13be357-9562c5d0e91mr5046716285a.67.1798730437172;
        Thu, 31 Dec 2026 07:20:37 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3cb86e62c4fsm22841631fa.36.2026.12.31.07.20.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:20:35 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 17:20:15 +0200
Subject: [PATCH v3 2/7] dt-bindings: clock: qcom,gcc-msm8974: allow a power
 domain
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261231-msm8974-usb-hsic-v3-2-d48dbdedb45d@oss.qualcomm.com>
References: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
In-Reply-To: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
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
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1172;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ZHwuoCpoiNuKu00kQDGcJkJEeLjfionfVxsBj8CY7U8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrNnK5JNhk7QsLeKgXoiyiTu/guRhQXNqCbE0Ac
 /qDFK4bHmKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazZyuQAKCRCLPIo+Aiko
 1b/WB/9pFupD4Ri/1vWh3vJU3Cg7o5pbr+pB+yQTKd/wpvpaQ7hQ/dTYcOhxf5z+U6z8LqneIJF
 B9ZRfeyQy/UtpRApI2fJdQy/7NHfGnecXucV6LeTs71JpZxHLULfFqwIRGLi7AS5gAgE8twQ3Rb
 ytvPX1bw4ZCeXY7h+RBWFwTbr3y4PnkzRzlLdQ/bEmhOrpFZNxL0PLWyROVVwic5l76zWFutvUm
 SKG4UHlRf65LVu26KjfqCGxtbIc2l+ffs7YN2Qe+HQpj4fPHosZ8ayFYK+03DoHZfpGNepvl4va
 3N+ZTiDnSXem0pWgK5xN0flj4ltiJZ/xkKNvQJ7/TxXGFoUk
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: c8WNpVYRFfCbHeTJjUCJfteg06Gwj_UX
X-Authority-Analysis: v=2.4 cv=G/uJgNk5 c=1 sm=1 tr=0 ts=6b3672c6 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=N-hMMUalJ19u-V0iceUA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA2MSBTYWx0ZWRfX4dbcyfIvnWne
 GEaC3KQXT5+QlCd1h8UEm2x2vM4/Ys/wGFZIjTcnZuSC2P+2Npz/gtT14D4Jp0SsSRACoDjI2r8
 A9TUW6bmv6LZR1FZZR3DsdGnzjJ5MRI=
X-Proofpoint-GUID: c8WNpVYRFfCbHeTJjUCJfteg06Gwj_UX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA2MSBTYWx0ZWRfXzyyrv8WFdVh4
 z+S8qJopYUeH349hnP5CQQ/O/TioxoAkMfOOt3WkM2gKWpMTmnG97eEDFeZUebsCq/tSr+OnKve
 Pi/z7JztyGunjXmwEGLoIfW8on0riiLwNvswIz4UXJW90e7F3dHp0NW69yAJ+p3pB4pVtT3+xpu
 aT5B6Rix6/dxxA1bpj+v3ZuVPBOtn7hH6wjYK/O5JkjljwpkE40SjrK/MwdgHWSyphqWq1DnYwA
 sOEjP9wt7Hqv+uX+sHoJgkDy1gySn2pS7zvcgWdGA9nYRjCsy9DCeL9lKSeXZ9XgeukdU58zttY
 fbXrcUMA2mFF/+dq1F4xgp8+np5wLKDwZnbwykJpAcQT0jO4COGGtdR4zaZQwTd7xyu6/5eSyPg
 VxZSlTalsg1KDTIENZ4Lfztz+musCod2d2bPaFujchjg32d8cHYdRL9O0Q/uXX4vdKv+0lWcOkC
 VCOyXhhRPc4K93KeFYw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 adultscore=0 impostorscore=0 malwarescore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310061
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_072039_479278_4258F14E 
X-CRM114-Status: GOOD (  11.80  )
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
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
