Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F1F9606A31A
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 12:27:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fRS0Q2b0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WyX9BYSi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wic7QcyV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=X1nACM3XJj6kgSXVo0BKEjfQq+//kSRZsMVyYy+h7Ow=; b=fRS0Q2b0a3yKOizggxXhUN89OH
	ZeoMe+K+tqiGCuxk6HHPefgaR/CdiVEtqThJBAh9oOmo8v4FTFXD6U2dV3vEjMffDxj5AL7MfnZ2b
	gI1u5fI1TpWNUQqKMlEF4C9Q8xa7l1g0gNYFIzXztWu9y07BOJMlWxmBsnJYMAa4xb4FVGg3gpAAM
	TzhA/kELT9aIOA4VY+dcQTDUAnSDHv9F7lv1tyga0JBia0p9WWbzPGVPcd1GlLMOPhWI1efdbzYU5
	QUh+prJiGlPou3gX3sydQsZs8ZvvUiMCmtWnkFfuzdMK/epYEatCD776UlMJ9H2tOslDoDICMigt3
	VQw5zmCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzin-00000000gMn-13n0;
	Fri, 11 Dec 2026 12:27:33 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzik-00000000gKr-0WbJ
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 12:27:31 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pAjT074121
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 12:27:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	at9CUe+u8OiCuK9BPejBKJr+9LN/H+WLZI5QEv0W88k=; b=WyX9BYSiTM6WycuR
	tuM7BiaG6FTLmqwCB9Ki/3CJAGO9PccPhl8MgU4AmHZ3nn+qpA3wOXaHS8sa+V6K
	d7CZzIcvoZlsqSbQ/PCDTWNCBVVuU0yvks6MU3RmjC5zE8u3y3GnftuZVaA5TgiZ
	gvzg3y36SiM7nwmtEBxCqwURQHvfUIm647+gzhhK2FpmuOUV5YTylcpLLU4/xeti
	d/87cw8pBgfwCzK/iMGK6zSKpyFl/nxzTsnbP9nDSfs44D+8n62TlXM5InAktGl8
	XZUvesbnGuBoB6EWvrKq4vmLxXKSiom207l17RGnWWg/zeDZy1zzc+7zP3w5fu2G
	8A7s6w==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt91910-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 12:27:28 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e7c8ba388so2642741cf.0
        for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 04:27:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796992047; x=1797596847; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=at9CUe+u8OiCuK9BPejBKJr+9LN/H+WLZI5QEv0W88k=;
        b=Wic7QcyVfdonGzLj03q5RIEjoZJci9CEukiSaTNzU1kHVgo/64A+ituoZQ8rUSaT+J
         QOfKFBqe2A6LlPQfpiV96a5VM4zc/IgyPD10YgZQ9PFJ4nLAzpH0JnVE6otx2c+9ZjoT
         hnSYgBnMaF+TxOWUZuGx9pkXPaaiuZ3jleEDj6yInU7Tiu3YK/XugMEoyOCloK95dknz
         UX0iEDdXwH5KQOy0iUwerWN14KXuU+d6CfeEmQXzgn1CC7N16GpWw7l7BUEsxG2ZAXjv
         8EVLJkIe4UGtvUfNkVSZ0bNaCTFgNZsy73UeMhXBf++yIwVgCmFb/nN7A+6PG8/KmBJg
         iMsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992047; x=1797596847;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=at9CUe+u8OiCuK9BPejBKJr+9LN/H+WLZI5QEv0W88k=;
        b=aWXMM1fvvcC+ivfOKtnZoR/8wde8iBM2Sd2WE5j3V4L+ZVVDPmx4/oReeogx5LKnu7
         bwDl1D99aqAJ3GQcGvHkUyCK54v5oaOK+GaXk3mTPLlGhRUvXJ/Xp34Ec23+tKtW8Hde
         P8r4jSGiLM/YN5JYQNXrH5spbTdNDGvEt6tA2+KIiSLU/x8fC3BPyihW98V7RiDPol2k
         cDhUYxubdrboXjzoWodao/OGfde4I9Y9bf+96PpQbLLELH7zw5wyCoT6R6EnL9LjRCMl
         AAi7uywl8f04uWX520Ui4Mqn1JxAJHzFcgKb4WpjB6LIN8L4XMFEGzNxqAEUtcb9Hxm8
         zx9w==
X-Forwarded-Encrypted: i=1; AL+hErF37frOwGtJ6rdnKPYt/2wAIx3e0VfTxMhK5zL48CZHKIS4DueZ1kLsit7WpVu+cA3AQsLDkaYhG6I=@lists.infradead.org
X-Gm-Message-State: APuU4Z+kGMd8S9szDpDL2TdrergWHrJ2Fl25+yTWgZ+Hf8pxQnM8yKwS
	68iEhM7FKzOq0Fsip/gWefnYb5a41Q6zAriTAqe+zJd04wi8j2U/jb25vNoHRh0haJT2wFjrj3o
	a0p33+9bc+mUWUFYoZ9pQh/f8/c9AfU1vy64u8oP5aJWn2u6D4yTbGF0Q0yPS9Ls0pl+W
X-Gm-Gg: AZFdTZdBfUDAMp17YVNglnV+0IITgpxfq6DHZteqiOiUlpDPydJHGt+20J3dg//4C76
	yAqc1lzStUpesWu2gBgEa1z0URlB5MiBsBwpWXxxe48OFXYsZthyXrrmN0gAvhDwyX4PuDq9e5X
	hrLACy9uJNt4GIeIR3Ckj9sqhORBO2gtZOiEVWIy3oawEg56p62ol+HnuhF52lLtOWIww6nH4V5
	tkeeGtJ4u14if8vIHqnJ0RYiPEcwEvg6PMT1FUqqoz0LptyomlVNOQO9JyrFYqNWUwdTkcSaw7F
	qQ2RHmdV2zfxY+b4mYr4vvEvD0w8VyT1+x24sjEs42CtWO2idXonJQcdtiSo+zae02v+jyFU99w
	tqzYtM+AF1QTUYBf2SquF4+nkGXpe5iQ3lfrPQDoINikdcuReJhP0+ugyT9nYr81XUIqG4Yc=
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr13385051cf.1.1796992046878;
        Fri, 11 Dec 2026 04:27:26 -0800 (PST)
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr13384331cf.1.1796992046385;
        Fri, 11 Dec 2026 04:27:26 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c160a381d9sm655832a12.24.2026.12.11.04.27.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 04:27:24 -0800 (PST)
Message-ID: <50e5404a-38db-46bb-9ccb-314abe15d3a8@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 13:27:20 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/9] clk: qcom: gdsc: Use GenPD hwmode to keep GDSC
 enabled across suspend
To: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-1-9d9ef2e48434@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-1-9d9ef2e48434@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0OSBTYWx0ZWRfX2uKEVCAe1TCG
 RR9FSnHW90iG27JmxoIesoNsLb95gLPCGgGtklNw2E1M4ipLBpmwYrJ0da53J5ODinwxSsgopdF
 rhQnvboGuF+EO2zIXRWRrhtbbsUVB5U=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1bec30 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=MjB6iF4OtMoVdDMQ9_EA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: TOlPNrLtDMFyUrupRm_eXN-qX1wxXpBM
X-Proofpoint-ORIG-GUID: TOlPNrLtDMFyUrupRm_eXN-qX1wxXpBM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0OSBTYWx0ZWRfX/d91N+dltGhi
 v71PQKNNJHuGSRmbbA4kaDO5v4cisHypathGaog+pRY0yZRS/Kk8Zc6cn1x+AffvsGt3lZrVQen
 q4fDkHf4tGkF5YhUwZ8CUiuWfb278e6zaoo7v9Kie1CYGdXD+w8SHBgX11F1rMp+q54y4IEC8hZ
 a8eGmNWHzIFaeOyj63ed86m2hIB2miabedlyKgIwyWIvUQ3FQdKAejuCGC0t5Mrkvqd1JBtNC8/
 yQSWOXN52td9y94Btks9S02Q4JtlvEEO8jEO9cSz9lFwLh6gdDIG2YvClLShZIw/YhogS0N3lGJ
 Ecp/GM/Q8UOWJigUBrbSSEg+Wu0pQ5/It3l+KQFkgELeIvUX5GxZSPIiU5D4097NAEsO4hmQaK4
 kZamcZ+kc7Hq5trdkZwpjVEMLEYRr4h2dQN4mE97wej65zl5dHJJhEN02nWxgexV+2TTwTRLjuo
 WR3B9wiNRpjBzJcCt3w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110049
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_042730_283852_CDF4CB69 
X-CRM114-Status: GOOD (  10.02  )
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 4:45 AM, Jagadeesh Kona wrote:
> USB and PCIe GDSCs need to remain enabled across system suspend for
> certain use cases, such as USB host mode and PCIe non-D3cold. These
> GDSCs currently use PWRSTS_RET_ON, which keeps them enabled after
> their first enable even when consumers no longer require them.
> 
> These GDSCs have a HW mechanism to stay enabled during suspend while
> allowing the parent voltage rails to turn off, with HW handling the
> parent transition to active voltage rails. Use the existing GenPD
> hwmode interface to let consumers dynamically request this behavior
> only when required, and clear it once no longer needed, allowing the
> GDSC to be powered off when unused.
> 
> Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>
> Reviewed-by: Ulf Hansson <ulfh@kernel.org>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
