Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61A24606A32D
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 13:25:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=awbM/H7U;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A16wq0wi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RBmQBESl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4ZQ8PaYHtGNsc90wrBO6bIOcyAFx0hkwJ17xx6LY6QA=; b=awbM/H7U6ymeIwPn6WlxdpOybj
	8qBxIWnFlnUtjdcTwZ7HxoAkWEupcmSrStSGQV18A6uJR1v/OyxOSmZXj/Z3mn0Udcq4ooTDls7j4
	WBal+nA0m/ZA2Jb6UlMQAATv2LUqS1Xz1Zwun7SmRcJHdnSd/JMJqIEt64+YIhcV01cP1kl0/06L6
	gVaHKixbgD+lvSFDbEE4N5fb7tDRtiBoCYh8aLSet5bzF8oHbebhlm/zos43gVpOMCB09GKaOIF1P
	gqlNwyuZ30wjQ3x6lvtB8duNhNnW3qiNEDejhfvwpgvcw/mTV2r/3lFDuMsWVgz8qyiKMZZpa9Vpk
	5zl/urdg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXxo-00000002aKX-0T8e;
	Fri, 18 Dec 2026 13:25:36 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXxk-00000002aH4-3lhj
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 13:25:34 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BICbFGj303303
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 13:25:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wdqqofH2coHS0cGo6a3b6lvxYBPw+BIxSYKj1mGKtEw=; b=A16wq0wiEDC7yklX
	CvZCQ4rBL4if0yE+F1KEo0PRUlZY/OVdSkLUog2qk3m+oFr+5TDY1gWbI4LmRPus
	guB4zry6xSV08ZiAfx+JKumJAcp9mjq4cBI4Yq8+8rcke7oLeRw6khLQ2wZUExx/
	yBnyWMU56cwVs8xZM1ItOnIM/mf4G7zOwn+06RH4a6VznoEKLbrGfUGmbClxitIZ
	J+QYYEGemaZV0SawRzNth33KL6OBmmovfmG58XS7QkrutYkY/nqGC2Yta3cbIe0y
	has4sWvt3A/ZDscH/+Wrc8b2Lgi76WQmwGI8o9s2YKCodrayrx45xagSbsBzDHno
	cfqu/A==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn50e05we-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 13:25:32 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b456fee3b2so1978515a91.1
        for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 05:25:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797600332; x=1798205132; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wdqqofH2coHS0cGo6a3b6lvxYBPw+BIxSYKj1mGKtEw=;
        b=RBmQBESl0asu/MLCYE32M3Fge4Idi/ox+YQrj1hZEUn6lhjHcIAsaxX8pEuYIXKF14
         b4++Pb0/qQbizaK8jcrz4cWY81q6tU5/QtKJ0WKcrEihpLkFE1luFa5lOQwuKYTMLSVU
         ARSKgFC74hN/V0pNLidO4vqzoJ+TzVpQaNlPo0+rf+LmPMWJkbtWlThDmDDxO+xGg8q6
         IDU8or58xC802yNAlYC2+J81b7ziGWpkBroi7uamoeU5gqbQv9VnSb3JOnpUn/gCHQsx
         vLvqrr9fFzd44alsrILvZlaaj89PGmjys/KT7dapDTCe4wF20RenzyFOiS3q//OdmAaJ
         nXOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600332; x=1798205132;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wdqqofH2coHS0cGo6a3b6lvxYBPw+BIxSYKj1mGKtEw=;
        b=Es59b258SdT/8/h5q/StDVsLx/quEbYcFAge06yYFZrQoFzkqL3e43Aw/ZOKCGccVG
         RBnaOfQ7cpQc/3/+57zQJ9/x+pH/axeEO1Rbt5UvcHRslurGQtOqhVEl0HilKXj61J9g
         xjX8HqMrGYDA0m43hWDVhIRYP326mgTBIUQ3WmmW0jT7kMnlwjWPBIhMfnR+BhgfpjZo
         rCYfNaWREygYsH8jSWJM+rTjcdIJuSo3IZyHzgp65deWlt6U8zKgA+gYFdDy085a418N
         Ot29Vni60+DYOYMLg6UdJ5AWjo/CtI6gJVuWge95rLjiXsN5HZ/GhqqvJHqR3dja7nK4
         Jd1Q==
X-Gm-Message-State: AB4q+uGwv/NqV+b8n2odbwMx5qSSwf7JtXdomtjXylCZ52Zpxd3WEgPY
	HISl66fuKQ+qKafvxShTzFZE37UBckC8lRDHVbGJ90vn2JZ78WM9xmI3LarYrTf13yro66bXXDl
	PXo7vc1f8qrvjTDvmFITXwiTw04zyRbOI1um73dutQxXFRtyUb1V7ceglFriWjNCdGd/9
X-Gm-Gg: AZFdTZeHBpx/57VjurAz7RvOnRHJ41WrNc/kM+Pgh6OJvrEWsnDdTitrfSFacqpHjdW
	iOIkjMq9CyylGiqO/U0dNMTGVOaI/DeHMVSUE8mTxN0NljaAK3j9ijEQAKuXXjhpcVau7IKWgnH
	qGSTkx7Lkz7NEffFYLxq+y2m7i2jcDy6FjqLgt/BuE1QPj2V/waTZFT6ocB+R2b6FhwNTwMR+t+
	gjEKFgAeIMx+z/gEPo1MXzlHxmYhimygh/OtaHiIoBZaHQXXhoqWpFN22imTY8g+PAQ8+32B2zK
	JnHjaOnWPtG3gxWtsPLPBoAcMONB5cI9AizDDOJOlX73aJqISVpcOczb0Z03NPOOLIz+OOI3Rr8
	zrIANlErgARRfI2fRfPs9hh6LW+qp4dlUx1qS67gp844P3W5IUde+5ZKSrkAlXtLdUJhGX479z3
	/i18z7sOMOJdWG
X-Received: by 2002:a17:90b:4cca:b0:3b9:732a:576f with SMTP id 98e67ed59e1d1-3b98f67934amr1587542a91.17.1797600331571;
        Fri, 18 Dec 2026 05:25:31 -0800 (PST)
X-Received: by 2002:a17:90b:4cca:b0:3b9:732a:576f with SMTP id 98e67ed59e1d1-3b98f67934amr1587523a91.17.1797600331017;
        Fri, 18 Dec 2026 05:25:31 -0800 (PST)
Received: from [10.204.78.119] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7ab763bdsm11368665b3a.56.2026.12.18.05.25.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:25:30 -0800 (PST)
Message-ID: <1b54aa60-2c15-4fa9-8ff3-e58cde3ddc0b@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:55:26 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 03/10] dt-bindings: display/msm: qcom,sm8650-dpu: Add
 Qualcomm Nord Soc
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
        dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org,
        vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
References: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
 <20261218-nord-drv-dt-v7-3-4c8863a69d98@oss.qualcomm.com>
 <sashiko-outbox-277762@kernel.org>
Content-Language: en-GB
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-277762@kernel.org>
X-Authority-Analysis: v=2.4 cv=DbaCOftW c=1 sm=1 tr=0 ts=6b25344c cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=wagSx8mppmel3z3lW08A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: Vosl96wPypKKnAipZZjkGs8qoTSqWHq_
X-Proofpoint-ORIG-GUID: Vosl96wPypKKnAipZZjkGs8qoTSqWHq_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MyBTYWx0ZWRfX6IpC0dKItlSx
 WBkcb8zvvpnrDhJ7uEuGurR9/1Cyu+76laTv7+8E9rcFQat5oSnSSGkSxvzl0TYsKtGOJMd3FKA
 B8vlLf6Xseqe67yDTErhfWt55BCF5BEcOnk7WJpePIR/P8KVmvSkkGUBoAXdELNsMceyG2TrziK
 vQFv28D/EN7MZfBRD9zn87cXNVQMQOL50mU8YOaqTijIShg1RJ2ROIZmzyNBo6HKFqscXPINEdg
 UZsxISDr/8pwGS+7utupkovbFJ5IsG7PzDQtEW2+DcADKkVihAccn3N5RevA4jtGL2+lMJh4PNh
 62MHiOQZkRzFum/Ky9UzYvE6NqG9SpElKlpH4jRoV82eln+tdEJDNqbeP08li0wuLwzBzI9nV//
 siqP3I+hMbJJQYzYQzzURC18SQQt+uqsbXUxMBnis86DWvfEwC3YC6fgCIdnQ1G780kyFSbJjXU
 z1mDVZ11oq8rcc3ffEg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MyBTYWx0ZWRfX6iCM6Ceuwnfu
 0h3Oy+pPF0wXvyCisfTZCjjt6homMthfTGawq02wHml2YZuEe2VSaTQoEKJVb4rFbUFQXEpGRNr
 0TmLsPY+29ksFJruIlvtcjfU+RZq9fw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 phishscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180053
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_052533_900517_4D90B66E 
X-CRM114-Status: GOOD (  11.00  )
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
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-6.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/18/2026 6:51 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] dt-bindings: display/msm: inaccurate SM8750 DPU interface delta
>    in commit log
> --
>
> commit bce373502b4fdc78ed508e2029c78b12507c0e67
> Author: Nabige Aala <nabige.aala@oss.qualcomm.com>
>
> dt-bindings: display/msm: qcom,sm8650-dpu: Add Qualcomm Nord Soc
>
> This commit adds the qcom,nord-dpu compatible string to the SM8650 DPU
> devicetree binding.
>
>> Add DPU (v12.1) for Qualcomm Nord SoC which has noticeable
>> differences against SM8750 (v12.0):
>>   - Added additional DSPP blocks
>>   - Added INTF_6-INTF_10 and removed INTF_1,INTF_2 and INTF_5
>>   - Added one more DP
> [Severity: Low]
> Is the SM8750 interface comparison accurate?
>
> sm8750_intf[] in drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_0_sm8750.h
> only defines INTF_0 through INTF_3, so SM8750 does not have INTF_5 to
> remove.  Relative to SM8750, the Nord DPU catalog (nord_intf[]) adds
> INTF_4 as well as INTF_6-INTF_10, and removes only INTF_1 and INTF_2.
As per the Pakala DPU block diagram, INTF_5 is present.
>

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
