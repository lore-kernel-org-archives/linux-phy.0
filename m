Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10E4E606A31A
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 10:59:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G6FearRT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=GrQ6VXXi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QhFqNSrR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=U43+ma3UkXUdnsqTLvm4Y+jz142wUW4oP47hZZjFi8Q=; b=G6FearRTVdOWEmvWGoTRYM0LaB
	o9Xe1qTj6eFB+8opdBpadzG1/yEsad7+DSd8JfKVjyislaDSie2UM3Q96LojwNiUhjf0hRcf3OcUw
	TsziQ1chFghjcCHZhYQkShST7lb3DAQzchAe7h5+4onOUl+GiceHE9gPnVFOS9FiQGvjQZchCOXtc
	QZzOtDt2wDdtuBxo80KeoZrVCD9PlpvENvYKdEj+5pJykKmEavG/FmmejJFbwQbOZLP9ikDmHorVc
	V8wBU2Q1fNdLWNA9JIjlq9zCBsiXcHBINL/gOL4rQs9DvdJemBycEK+BLBuKlqKihJkOHEZFW3rLB
	6blhgc+A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYi3O-0000000BFgb-3FDs;
	Wed, 02 Dec 2026 10:59:14 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYi3L-0000000BFfl-31cG
	for linux-phy@bombadil.infradead.org;
	Wed, 02 Dec 2026 10:59:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=cgQeqw65Kn5S9IgIaDgYxHtcPvV+67RLXYlUY7LAYRc=; b=GrQ6VXXid3TkkES8uDCaSQ4cAz
	+J6FtrVpV/XGItA3G3TMydNHAGyIsOsEy4GUhzoxhCbfWJQrDyQQvPle0rJcBhLqLlb4OSb8lzEAp
	/pb1cqDs3/h78QqU7V5oORXN2B+2UDqsRn4x46/VaVHxFzkfrgMlrXpZwHq30amU7HMincPIApCrm
	46OXsnQKEQKOQHWmvO2Ld/F3LuMkZ0wZumasZSR6XPJfAWra9A8fXfoTfISXpshyGyuhCHfWvDZUo
	pJBBtg8aCv1dRwujqzK0w+qxdmewiRVRYCIy93jvpFRTXVpz50e39wZCKvR2ljKf5XEJUtH/MYl1D
	A7T9u1Jg==;
Received: from mail-lj1-x234.google.com ([2a00:1450:4864:20::234])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYi3I-0000000CCPI-3jec
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 10:59:10 +0000
Received: by mail-lj1-x234.google.com with SMTP id 38308e7fff4ca-3ab1e5a01a1so9517081fa.2
        for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 02:59:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796209146; x=1796813946; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cgQeqw65Kn5S9IgIaDgYxHtcPvV+67RLXYlUY7LAYRc=;
        b=QhFqNSrR2oSvrMyc3YXnGkkm709jGtmCJA7vUEDCnMsIlOiNCEDkqi6Gg847ZTSYML
         wsV4+hybTqtqagedpzTYcdzB0/addqkcAjd3RqUsaITxQvEXFTZUX5EAxRBEKzy1o6zB
         0GdBPBspmGv5+YJNSJUMUTRPcjztfuqrezbipWBp4ynOv4yn57M/OWYotdDQzjUuXKd7
         BrqzueDtxIBOcMPVn1CGoMzVfMVUSV8bb7bmfEZQHaD5mNHwyE+Je/cLJy+eLPcQYsSV
         2+XhkaIkKbbLcEym6/0U5by0cGMhXWINNLYtQqGgb4G0y5ZPllPa+j6NxPUjgm6Zmc4F
         FGgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796209146; x=1796813946;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cgQeqw65Kn5S9IgIaDgYxHtcPvV+67RLXYlUY7LAYRc=;
        b=iQNSjDviPa3H1wY2Fp0Jgg7L9HzYcZDOf7D8C3Ie0yVAjhN2720fVjIGoR3rX32gS1
         aZ7Tb0fO5+YFfzUY0/fuwCpWqhLwve1LIY5U9qxwoLjtrb9KpIrtm4UJ9cWyH8rZ0ZL3
         CQ+UcwyWyqi3eUWnlmimezOkPk6kSy/1c7fkNB69z/AwODtiArd3k7OpvGMUuFANIgGY
         8iw/L9zpblMqmPx4PPr+24u+wrXFpMtKvExLiw/uv6rcn1UG3eDfLKqX4q9ytab4pm4x
         mrDbuPW6vlxk+AZy33bQZMqjL+6zsIa+bBaMPjn1wH/wImJd9iwzlP/914WUvFHaToXI
         gdog==
X-Gm-Message-State: APuU4Z8PX7nRERdo2sjx/03JmHWNDq7mc/5m4n8z6AMc+JcXUI24pKwb
	tj+e1LI3mIY9mq5/Iiycx9hAMHc9GCFlc9LANnhso3DNsipWU/BhDg+HCs/1cgZyEG4=
X-Gm-Gg: AZFdTZelbTsFRZyoCkTEkfQR2oFP5Ng3JvpDJS30/tsM6mXC5OV9lW1ybGxgFB8XFLv
	5aJHPYfcXMbehLXGrbQor7Kq2xXrboG4ck4MGX73DkJb477QvO6xGo9wiap6gQj699wLEaMNyOU
	yDi/da25Nda0iQZx841tT2R32nLqXFYJ4Eaf/06p2LWEgD/FEM9KMoWvM3rNQsUueTarctukO6a
	haR+vRyVgsoxjceovdr3MVGnIXzCkHadtjGFxku5Bm+cA4EoN8EiQmn4UYeLAD1XsYYIvp9lWvb
	LIwmyvcdGyt45/BSvSp9YqXmqoXFV4JwdqhT/P9y3HLNBl2JykS8EbV8eagkNIO85RGPoNTLO2k
	XS+PwnZbiJW38wHMLPd+a84DMygNxXQNxyZiD0Jyiqs7ND4p068jvQ0Vgo+B2byIUFtUSr08ZyN
	uFtx32nPeEsFwaCmk6Ck8I+i6BCuXMHbcOLPb2M51fYI56SSgLL6wM/DPuOX5GaFW06PI+h71l7
	6tHt/pFfbgWxfvvfIrydQulptIF4L+S3/x1NrJ6TMiZKYLuwZPiEnClI2Mo4dYjcAM1Jt+fN6eL
	Bkdj52KGnuJtlrPlUUNvuuiuCN9QVrbjOpKsNZBnnh42Ok6ihf25N3bD98AlI8KiZHhHY2DMDzf
	dK7DBBg==
X-Received: by 2002:a2e:965a:0:b0:3af:c9e3:4cd7 with SMTP id 38308e7fff4ca-3afc9e34f53mr30928591fa.2.1796209145476;
        Wed, 02 Dec 2026 02:59:05 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3ae805215ccsm94406451fa.21.2026.12.02.02.59.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 02:59:05 -0800 (PST)
Message-ID: <7c929a2c-a094-427b-b845-a7fd7c51bbb9@linaro.org>
Date: Wed, 2 Dec 2026 12:59:04 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 10/23] media: qcom: camss: vfe: Add support for VFE 980
To: sashiko-reviews@lists.linux.dev,
 Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-10-a07210023c55@oss.qualcomm.com>
 <sashiko-outbox-245405@kernel.org>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <sashiko-outbox-245405@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_105908_930799_E52B2416 
X-CRM114-Status: GOOD (  14.98  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 12:14, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] media: qcom: camss: camss-vfe-980.c duplicates camss-vfe-1080.c
> --
> 
> commit e20213dde33031da1100287d82f158904f28c1da
> Author: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
> 
> media: qcom: camss: vfe: Add support for VFE 980
> 
> This commit adds VFE 980 hardware operations and attaches the VFE
> resources for the SM8750 SoC.
> 
>> diff --git a/drivers/media/platform/qcom/camss/camss-vfe-980.c b/drivers/media/platform/qcom/camss/camss-vfe-980.c
>> new file mode 100644
>> index 0000000000000..47f6c18190acf
>> --- /dev/null
>> +++ b/drivers/media/platform/qcom/camss/camss-vfe-980.c
>> @@ -0,0 +1,213 @@
>> +// SPDX-License-Identifier: GPL-2.0
>> +/*
>> + * camss-vfe-980.c
>> + *
>> + * Qualcomm MSM Camera Subsystem - VFE (Video Front End) Module 980
>> + *
>> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
>> + */
>> +#include <linux/interrupt.h>
>> +#include <linux/io.h>
>> +#include <linux/iopoll.h>
>> +
>> +#include "camss.h"
>> +#include "camss-vfe.h"
>> +
>> +/* VFE-980 Bus Register Base Addresses */
>> +#define BUS_REG_BASE				(vfe_is_lite(vfe) ? 0x200 : 0x800)
> 
> [Severity: Low]
> Could VFE 980 share drivers/media/platform/qcom/camss/camss-vfe-1080.c
> instead of duplicating it into a new file?
> 
> Every register offset, client index macro, and callback in camss-vfe-980.c
> is identical to camss-vfe-1080.c except for the BUS_REG_BASE addresses
> (0x200 / 0x800 here vs 0x800 / 0x1000 in camss-vfe-1080.c).  Parameterizing
> BUS_REG_BASE on vfe->camss->res->version, the same way camss-vfe-gen3.c
> shares a single implementation across VFE generations, would avoid
> maintaining two copies of the same code.
> 

If so, then this new file shall be removed.

-- 
Best wishes,
Vladimir

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
