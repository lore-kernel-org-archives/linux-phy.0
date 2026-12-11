Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF3CE606A31A
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 13:03:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GWELrLDw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SmVhY2nI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fOp0zNNP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gSZwiGuOD38ejGVlzqQdonX8slV8HGdYQIXQgXPS+As=; b=GWELrLDwcHR+xlo44W/u+Styfg
	zabLjWeAYEVccTYdfwf+4Yz13RggfpgFIU+FOdnvqGlbHmSsR+7gCk7drp3BIU1uLxp2j38wGpZAc
	5K1Ni0M586FCK5QTx9CtCwFH7pavdABlg9N0Du1H4aukYyl/iODwABhDVs+l9OnFBAWkF9IjrSUV3
	w1nH+XkpNwveAttPmVcsUi+FzVORLDmqahrXsGRBzGqBUps4BtOy3RlJGM4h4ng8oh1YwI/nrg5H+
	rRWMSx/FHzuB1BE/xXIwfExkX+jsi6Gdzs+rKQm0aFheHz97edqzHIZRA3u2aPEfEiLHPkDd0a+JW
	+mbA7u2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0HA-00000000lB0-2qxc;
	Fri, 11 Dec 2026 13:03:04 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0H8-00000000lAb-2ftm
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 13:03:03 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pF0K3882356
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 13:03:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	f9UHKaQ7ZRG5Nm+ONIxfFGTQyBr7rVEujnLcYd3hXlI=; b=SmVhY2nIvnwcyhCj
	V694WoqkC7wXKW9hqJuIItZYtGl2Kx9GovYiixibrOP8Mb3P6w7jFKAwVdgIBisO
	DCzvnLA/iuCK4MB1V0+Zbf9I81D/s4XuLPOIMEVo7bUrP2jPuCOz2Qt41IevChur
	YeOQPF5lBX3FlE4DsSin7YZdYeC9ALSRuzSfHmiixp3VHuiFFoKvFb7VN8jC1MWQ
	HmNCny4htLSTO/wcnhXYVX+3LdRyus1lWfqdxVu4S7mi2L4a3mivLHYtkOyIgEQ1
	U3Yti2+7YMQk3dAPROGGWEqIiaMDM/6ieEDs5UDGACb78O4feBlSbMoA3BYWxQVu
	AKo6ag==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv1cmb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 13:03:02 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99af36c8b98so9236241.1
        for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 05:03:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796994181; x=1797598981; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f9UHKaQ7ZRG5Nm+ONIxfFGTQyBr7rVEujnLcYd3hXlI=;
        b=fOp0zNNP22O82CECGsAxeUhBSpOo72vr+cnQ9kl3knH1c76PTOfhiog/2CvWi6Kt8A
         XZKjYEIE5+PSIwMuNrB+1In5t3CH00ql1is+MdXWtyg/8jIYC5UwicyszAha3AJdzfF6
         CnsWwfZQekQNRBsxbuJuruT21L1HKiBQRlgkEL10DWJDXar7ePnGKr6bwlOtzY3bYkWz
         oIyhA2bo96m7vyv2+Kvb84+vIYIIssFC0FIHjxbett8B/oXMmJ9kJxvYPcir7iAveE5A
         B7WQQM7DnyHnaeO66dTmZ5LKEoe4jQIKIC6U8Y4NRNvSaQT7L4x9lQvjzxOd06c9IkQp
         7zAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994181; x=1797598981;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f9UHKaQ7ZRG5Nm+ONIxfFGTQyBr7rVEujnLcYd3hXlI=;
        b=zDZdii67wLsarb/w5+P9DPY1mOft7/yiLMgBM0TioRPertz3s68/wMx+8oc8nkEtGL
         UXfWUPX630pHoqDVbadTiK6xyZQtKbLQlL5UWl47eKf3/MglVkU2r/tCDMbjDZXGet7m
         Z+h5cXOAqgfYyUq8ntl498zOiDBZ7RNMzE+kYHGaSrzQt8fXgGGMRj6TsAGGml7fuwma
         esXc9XOmILyfXMgu8NqVqAKmjbfD9mZZYM5D3tpfzK9A3MpvGOVhpk884/BEZtCgu2Xr
         2T7vtTnQTrsnTLK6d6tEAWWO+zjQwKO9qnUp+YpCp4uCwMLUGuGCKDlM6WvM38WpJP2O
         3QzQ==
X-Forwarded-Encrypted: i=1; AL+hErF+QWG8q2hiGaux8frgly95eOdTqlRUU8QEq+xk4ZgpSJ31+cC0aUQO4Wls2nrBGrPGEW3vTQn0Vq8=@lists.infradead.org
X-Gm-Message-State: AB4q+uHxGbYyXgtlDQVi0dNxREEMyPi5UqRtrQa3aSPv+Gniue/6eH/E
	0NRZMtrSAM+Wk3fxF9VokvZSQ/hQwwXIktA+jslGIBaPanPK7wfD2OSbr3Mbsi9XHp3qffWgw82
	zp1+Ztq2cy/L2/zioSE1P8L9MqeTv28H8x5qTlVpMhtGtfrc0zB0pn0GLNhFXDrq9bngu
X-Gm-Gg: AZFdTZd7YtB8CGx1YgPQhFAS7Bx2CVfipV50WqCb7fU2exps44hlNvUE/gI2SDJheTk
	tpx9wtfRaMMFBokJKyy19+M5Gq3qIi0h2tlMal+63igQJ0SjoN/uyyaJPXP7VTVulWaLHWNMf3v
	+RdxvqHok/MUTilOEU3FaUhUAFNTa9XZ0s+tyW5e5kgAMVQvwNsM0WVMyeSYlmn9aOigPeS9pLA
	p0+RoIn34zDvChuw0B4t19pH/oLcZHTX6YqKVZenJRO5GyKK405EtfjtqWkKuMQLR5iQ6GNk4rh
	572fS39kVQDR38KGdtLGFU7S2cZpsbwJsG12rFnRi6SyRL7fUa51q5Ezk6T5//cdUoki/4zB3gf
	fnv7mB93AJFLMUTF++yYDI/8LTxsbnztjT87LsmbaEHFlYIW0oVsSmngKq7hKl0McrlBm+x8=
X-Received: by 2002:a05:6122:e006:20b0:5f0:47a5:5b02 with SMTP id 71dfb90a1353d-5f067685a78mr1760084e0c.4.1796994180546;
        Fri, 11 Dec 2026 05:03:00 -0800 (PST)
X-Received: by 2002:a05:6122:e006:20b0:5f0:47a5:5b02 with SMTP id 71dfb90a1353d-5f067685a78mr1759976e0c.4.1796994179903;
        Fri, 11 Dec 2026 05:02:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0985528sm78063666b.44.2026.12.11.05.02.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 05:02:59 -0800 (PST)
Message-ID: <c595f067-b3e1-4924-8661-6ce654019df0@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:02:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 6/9] usb: dwc3: qcom: Add support to keep GDSC On
 during host mode bus suspend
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
        linux-pci@vger.kernel.org,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Prashanth K <prashanth.k@oss.qualcomm.com>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-6-9d9ef2e48434@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-6-9d9ef2e48434@oss.qualcomm.com>
X-Proofpoint-GUID: fiypWUbi7IkK69dcttFpx2nRBiSbAhLf
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1bf486 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=j4lAi5ANk8ZcDuiCTJUA:9 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX6l1JP0SK4/8O
 4zUAbcsKijUXrC1N3iuXZSioK90neb4VVzST11Sr35XZmUZGPm5sXy6NalQoQUr6EblhcgJUwAw
 Onbsl8sLP5q+zX5g2dqEZ0d/h8PIJ9sDnjRzJ+ayG45/ash14kq9EquxyprjSUt5hHJ69fs+b2Y
 LUYFpCUtxMnTiSwN+GFPn5qvbN83hEL+HRNMpqUAXpUZYs2+5rx5MCkb6KH/fPIU3OSCughNEf3
 JRWuIqMIclxkDAzV/lqdgAkbnmlyHFAyuuv2fT1hqltXQr6bfOJpCoegdw3YoWYdDjxxL3JjMdL
 W8Kmu4wdvLIsU88uZFLBz3+f/YSpdnhIl+5tar9QmY6zmHTFH0IFJNNBKCr7OqxiB9axLF53cwX
 PJ5BqrdXWg5KBqVQOGwslM9maTUeIxtyRyei5zIup7pJ0GnCVWmEbUZKYeH2uJb70r/BS+0hpdB
 TpS2IVnrSENZ0gy9Nng==
X-Proofpoint-ORIG-GUID: fiypWUbi7IkK69dcttFpx2nRBiSbAhLf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX/B+aCXo2IL03
 Qg/RC4C+PnY8M9arFAhDOm5baZSexv2fLl5zpyz7kUbPfvPk9VKiHIExvsgAzTwRm8NmOQLaPdv
 xOPdSypBmVO9DzSZnwPcwb8v/v0+emo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110051
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_050302_692431_D8E9CAF3 
X-CRM114-Status: GOOD (  19.26  )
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 4:45 AM, Jagadeesh Kona wrote:
> From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
> 
> When we perform suspend in host mode, there is a xHCI crash seen on
> resume. During bus suspend use case if the device is wakeup capable,

This goes in the right direction, but we're missing the 'smoking gun'
as Claude would put it.. i.e. what is the difference in the wakeup
case vs the !wakeup case that makes this a problem

Konrad

> the GDSC needs to be kept ON to retain memory and avoid SMMU faults.
> Set GDSCs hwmode to true to keep the GDSC ON during suspend. And set
> it to false to ensure GDSC is turned OFF during cable disconnect or
> non-wakeup scenarios.
> 
> Co-developed-by: Prashanth K <prashanth.k@oss.qualcomm.com>
> Signed-off-by: Prashanth K <prashanth.k@oss.qualcomm.com>
> Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---
>  drivers/usb/dwc3/dwc3-qcom.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
> index 850e377aaab6bca8f411f0bbb6f8dda5de8baffc..0b514a6b2869150807ffad28ef4c04da42bb4067 100644
> --- a/drivers/usb/dwc3/dwc3-qcom.c
> +++ b/drivers/usb/dwc3/dwc3-qcom.c
> @@ -13,6 +13,7 @@
>  #include <linux/kernel.h>
>  #include <linux/interconnect.h>
>  #include <linux/platform_device.h>
> +#include <linux/pm_domain.h>
>  #include <linux/phy/phy.h>
>  #include <linux/usb/of.h>
>  #include <linux/reset.h>
> @@ -410,6 +411,7 @@ static int dwc3_qcom_suspend(struct dwc3_qcom *qcom, pm_message_t msg)
>  		for (i = 0; i < qcom->num_ports; i++)
>  			qcom->ports[i].usb2_speed = dwc3_qcom_read_usb2_speed(qcom, i);
>  		dwc3_qcom_enable_interrupts(qcom);
> +		dev_pm_genpd_set_hwmode(qcom->dev, true);
>  	}
>  
>  	qcom->is_suspended = true;
> @@ -426,6 +428,8 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom, pm_message_t msg)
>  	if (!qcom->is_suspended)
>  		return 0;
>  
> +	dev_pm_genpd_set_hwmode(qcom->dev, false);
> +
>  	if (dwc3_qcom_is_host(qcom) && wakeup)
>  		dwc3_qcom_disable_interrupts(qcom);
>  
> 

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
