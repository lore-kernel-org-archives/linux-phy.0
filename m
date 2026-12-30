Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9A7D606A690
	for <linux-phy@archiver.kernel.org>; Wed, 30 Dec 2026 10:01:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=smWAaF86;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OkEVOqZ3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=y+QzSmZnO/lr6qZpLtUn6PBKtw5LAznJ/LMXpIF7ZYY=; b=smWAaF86m95omEBjkCHrInx/MD
	4kEbNKKIyVmWI1xDUfiORknmxEgKo2F30aBctsjRSH/yphDJVH88SuLsQhtKaYWdjR6CzjSCMXugU
	czIvcJqVb6WxOyMwj3JIlI2Ck80HrlL6psH1BdwBdob0whNqAYL/++AntlyfZ9giOpEUQLht0kg04
	LPwzXtIBAv90zvDlki6+BIYP4jLqjrqybe28xooLGNTxBOcD9sVAJoTwNzAxSmiVuQbmrkWdOaVcO
	TD3e7ANWNs1JQgZ4AtqOBL0gHX3rrdcPGbAT4pXYNf1/D4762wiZ00GwgbroFyf29YyKyY0B5OwVk
	XYrdSTPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiqUw-00000005O5K-0Fdo;
	Wed, 30 Dec 2026 10:01:34 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiqUt-00000005O3W-1nlp
	for linux-phy@lists.infradead.org;
	Wed, 30 Dec 2026 10:01:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798624888;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aurpnZkr7hU6WfhcQ6YR4FtekMumULSZItT7lYGKG8E=;
	b=OkEVOqZ3beIUaBuFcaLnYixvcIz3dBIYi63xLptjtd3lKcE3I5d53W9WhoQDKjAJYs0OcW
	IE2xkwB3s0n43KtpjWq9sCKCoLsUQ1a6dh+4xn2TMudbOeLO3ngOD4K9FxhYyJ1nVGCFR3
	PocRxIivPo7Rq7lUZ3pUamIe0B/gVpI=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-612-uxCVUySeOgK90b-o9fbc8g-1; Wed, 30 Dec 2026 10:01:25 +0000
X-MC-Unique: uxCVUySeOgK90b-o9fbc8g-1
X-Mimecast-MFC-AGG-ID: uxCVUySeOgK90b-o9fbc8g_1798624885
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bdb750b41cso52140785e9.2
        for <linux-phy@lists.infradead.org>; Wed, 30 Dec 2026 02:01:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624884; x=1799229684;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aurpnZkr7hU6WfhcQ6YR4FtekMumULSZItT7lYGKG8E=;
        b=rN2UJHJe+EaAWdcYIRrlompT5jVx8tNtNIHe0AlSUtCB63JvVU5GdM2FXYJUsZ6I+x
         F+VdkahNSfWJbpmJvJIP2cp26ne53vob7++Vy0Pf8FTmpxLM5o8gW1EhEbIGkCSq0Dq3
         5cpsmqNJE/06jiUgrJ84nnwsPlgSa+oF/i7IeZcFQoFycRqVgdV+vdtM7RugiXPe5vP/
         N+m7VE8pNV5vlXnCLUEq/IsAaGh37MrnWzJWTjmsYgwTgCOPo10ojfSGn4Q6bBRx8PjC
         qBaHZgWgLMg4k9irt6UDjsqQfMemd04mV65VTNz+ztzarV/uzUhAuN4abDT/hYMmawyN
         h3qw==
X-Forwarded-Encrypted: i=1; AL+hErH0FRYkaM5/z1eCXX6qtQCnm2zmVPBgxZOe7kFBFONkjrWyM24uYTgry1WaUHBnlw+egziuI9G1iYk=@lists.infradead.org
X-Gm-Message-State: AB4q+uE6XSgftPfk/D8XQBlsY7BLXUcTFPi12kT8WAFcrc1uGEau8Acw
	g2UevfaCXqh4FC9Ox04IK2GV5nmHHNRTdDgGOT5WTSO6Jflu81FUbG1XQXbfH++Hm6CcuUfkZq1
	GftXeppY9+9bRV7eTzwwov83uq/WoNRa9kurwiprzXQ8T2NF1i9JcWBFgjs/jxpcg3dk=
X-Gm-Gg: AZFdTZdidvM6cfiD8Yp4zxwcBnws34q7kojrGE2fIxACoIiKbv8y63vXQdSd1iGu1QE
	rLZYxLr0WT2br/lYWLmPenyPJj91Nr2FvTsN5KsLqvGoflMiUaFtzo0le1NhOcQd7Wpn+G37kDT
	uA+NsvijoliJc122OiKv7xM/8TPFZrtcAYdCOyEHDGPZctJTPqk7NRdMPfkf7IB9pbTbXvpbBON
	pl/X21tnqRS8nm1AZ/c55Q1NSTwIvXEW9m4T2+m6o1lJrcrLmugHt/GhfCycdj4UyIfYAAc3r7w
	xKvxWwHq9KzAnvLtyKlKRV+Y8MwEAYni0YaiKw9G03DwzC1n1Z63ryvZevzML5wSsttFhOHSrto
	DDnWemA+hKz14Pq63TOlmKfMa+IpNl2mcUEqSQRobQ5dO7qHDuk1meaG+MI9HzgalEgvlc+6znh
	eT1B4Uc5y5CTxptlYzSvCB56jDdwjJnKfm/UyRZRbrNG1quv25xL9BiIqKYUUNSz5ly5gzpMeii
	8J2SE5IgKfBNppxVhvIDypb9iwnavmrRt7PekA++3/16IAH3ekoXN9p29pBKYcwrw==
X-Received: by 2002:a05:600c:3489:b0:4bd:99cb:5dbc with SMTP id 5b1f17b1804b1-4bdcf85be6dmr405100165e9.4.1798624884525;
        Wed, 30 Dec 2026 02:01:24 -0800 (PST)
X-Received: by 2002:a05:600c:3489:b0:4bd:99cb:5dbc with SMTP id 5b1f17b1804b1-4bdcf85be6dmr405099805e9.4.1798624884153;
        Wed, 30 Dec 2026 02:01:24 -0800 (PST)
Received: from [192.168.1.99] ([67.218.234.114])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad3e6esm618246305e9.2.2026.12.30.02.01.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 02:01:23 -0800 (PST)
Message-ID: <096bc191-dbab-4085-93bd-80d9229db336@redhat.com>
Date: Wed, 30 Dec 2026 11:01:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/5] dt-bindings: phy: add spacemit,k3-usb3-phy binding
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong
 <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Inochi Amaoto <inochiama@gmail.com>, Junzhong Pan
 <junzhong.pan@spacemit.com>, Chunyan Zhang
 <chunyan.zhang@linux.spacemit.com>, linux-phy@lists.infradead.org,
 devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
 spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
 <20261228-usb3-phy-driver-v1-1-afedf9d632da@redhat.com>
 <20261229-curvy-fervent-quail-bded4a@quoll>
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <20261229-curvy-fervent-quail-bded4a@quoll>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 0jihvUFfp_i2LWXa0JcDm9E0gQiOnZLRfb-23iZOghk_1798624885
X-Mimecast-Originator: redhat.com
Content-Language: en-GB
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_020131_543139_DD09FBC9 
X-CRM114-Status: UNSURE (   8.20  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-6.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 29/12/26 10:19, Krzysztof Kozlowski wrote:
> On Mon, Dec 28, 2026 at 03:23:12PM +0100, Iker Pedrosa wrote:
>> +  ports:
>> +    $ref: /schemas/graph.yaml#/properties/ports
>> +    maxItems: 1
> 
> You cannot redefine core properties.
> 
>> +  pinctrl-0: true
>> +
>> +  pinctrl-names: true
> 
> Drop both, why do you need them here?

Ack, both points are addressed in my tree. I'll send v2 in the first
week of January.

-- 
Best regards,
Iker Pedrosa

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
