Delivery-date: Mon, 07 Dec 2026 13:07:10 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xaXUs-007I4u-1a
	for lore@lore.pengutronix.de;
	Mon, 07 Dec 2026 13:07:10 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id EA5E920002C
	for <lore@pengutronix.de>; Mon, 07 Dec 2026 13:07:09 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=MypqWMGo;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=0rwYr2dt;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 198.137.202.133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796645230;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=2MnYIHhI0+llv1758vLq5vkafW47FY/H7YANholL6G8=;
	b=GE9fqjUn3DhRnsnROm+Ps1aVR95ZiHcfSGHpU/RppItX+DPUMyP4Rxb2U4ZZg9fI3dSCNv
	Uz/HZfWrgmdIagyBcrKb5qzwZA632f797h6Ov3W/XOjHiN+U1HOEN2cgSxpzEkgfTONAz8
	QJ5JgvRFQwa4xxXbj7kETb4SVwPtf8zfyY0UdwsIthdiscozRuE0LB1NmSWrIJ1F+xeiBe
	ZTT29MMme4k0lNQAh3z/q1GpJ02jO1eAL/hdHKNSSt3UE8wrGCUHvBheJzU764jyIuEsdZ
	X4JEiTKn2JT13XI1cHNb/pycy+UZLXTkM1VUbdf0/q9XLw+EcS8Q6jGC9IfHHA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796645230; a=rsa-sha256;
	cv=none;
	b=LKPsX6MrNKG6PZ5d+MrOpoXFPBSJOHYI/QnoP/b8mwOAU0PiN3V0WJPb+1TL9C5PjnRUa5
	bYUasCTRDg+56yDijmlb55ywS9TT5SDgavSi7yzhBJ+dY5I3LADW5pcEgGngPnsuNCtdwu
	mbgGjVkF56tb/IeznaID4FUTvzmXgBavhCjN0JJDJ3qVxdYswCnpanYG/R0uT1Y8O3hjGD
	4prV3DQTJzgH7KcWELHRZPrqNUq7bISuI+W07gqeMQHZ3+AjkxIuvaBCKttBPZRZx9fMdx
	EHw5JHz/gHQJ+ZVhL3SnKt/in/W245d2VU3oMRXwJNjl63xLniyH2K73y4OlSw==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=MypqWMGo;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=0rwYr2dt;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 198.137.202.133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2MnYIHhI0+llv1758vLq5vkafW47FY/H7YANholL6G8=; b=MypqWMGopq/wUk
	mMsOlIINL5yoPQblfJ/9lvHP88HYUVhauY4OswQ6eanhqJVNVHu8j0Ch1uAhPZY7+btrXaPiePKeq
	oc1PL6IzeEExftqy0Ni2uWxrA842WGoh2mEuu/nd38k/pR/jLqb5J0//btoSj4PNAh6bObnU2bLvE
	upiJWPJVWdnJYFXtN5ZTQ5GL0XMVtXYD0+ZDxnSo/bfGjjwdcl9DG2R6hqO4Qh1b7lSQoSorGQNIl
	S1G8GIcQrhrCX+xUPtwH9qVmEafcbI0JyZ7ha3CDyXV49HVDIDo2KcR5DA8VA2rfYLFWdwe+iEuiJ
	iJkaS+CbFrOApqk0MpWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQL-00000005V18-0VPZ;
	Mon, 07 Dec 2026 12:02:29 +0000
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQI-00000005UsA-2doe
	for barebox@lists.infradead.org;
	Mon, 07 Dec 2026 12:02:27 +0000
Received: by mail-ej1-x630.google.com with SMTP id a640c23a62f3a-c5545be03dcso191217266b.2
        for <barebox@lists.infradead.org>; Mon, 07 Dec 2026 04:02:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644943; x=1797249743; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2MnYIHhI0+llv1758vLq5vkafW47FY/H7YANholL6G8=;
        b=0rwYr2dtMKZ9V5wc3ew+R/GPH9WnPm48C654ui0rWEtECe7RpohPav0JOX42m1i9w2
         bD2fHFbXT+d4W+I1PDVs+kXEs0cBHSRyncM3/DU9wyQa+ljVsjgaj/kutdRaNZBEiO6i
         be0xLPFaAAUmPXjRlV4wvj1WNsHBAT+PzjBeOAQ/V+naGzMgfFukAhvhhJmP0IUsw727
         opGUPIXGwbqDJQ9vkHmCfdUK0QvtB6qu1qB/yuGF4072P53mAigPRIpZ88demw8UcLDn
         ecu8n2c7Rr2GVaYrgnxtZMbEBvyJ/gIukZtbGIRYi8nAYzRuNQjNudwFsFS9u2USgh6m
         AJJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644943; x=1797249743;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2MnYIHhI0+llv1758vLq5vkafW47FY/H7YANholL6G8=;
        b=mfxG9LmsguvEF4vFZUQW5TJtzNwV7FZ/yQ1DndaY+dfmyKlg8mggWsjk8z8Fd1Kxoj
         i40CdZnqZAMLzttG003GUEwLuy7pGiVbo+RW92zpGUE0eNN/bWARaeiqNXlRYbBnc4n/
         Ks8vDWgS+0hoXsmcDWKnSLFfXWbcefyWvCizA84R+05g0nDHtVAfF1KaZ86F+sMVq3Pn
         PwpqaFqNTSpEP3TegtXGLQrmbiNpUAVyr9uo9ge8kR7NPh87KHC7mBQFOVzjB+IlUZPj
         uDfjyKDDLsZplfw3JQv91l3oE/sq2jdVka5vo0l+SvPBS5rntBJ87guzrO9cX+59IqEp
         ed6A==
X-Gm-Message-State: APuU4Z/hi9GQ3QChC958xkqzzuR6FuExfpg+c2K6V3SMnRXDcvLQOf8+
	ciCh1mZKYRgewdURxeALCVu3wMngrpT+BUy/9WVMP9ntELcDxQLe+oNR0unQMe08
X-Gm-Gg: AZFdTZcySzerlOYcNu8gJV0nOJZ5FjgP3w/rsjN4EVy0IY99CSkGFCsEPfq77Z0lkze
	SjPB0Rx9zAst3utVVWOlEMwdxY+nUqBAwqxTC4XOFPxb6QRlddKHBSwkxhqsrjdYIc62C/aLCp2
	16X30JKaZa3py+Vmbbl6Xl/zj/bzfHgTxtvqnVZPF7ony5WHjy5xC3Dd1NlNXsLujQ3PbNFIbI3
	D3h+AaZUOe8TXEXHSJeTqWQF9+/N2opArIYGoZY4P46lpnO2NOCoFM+LY2+goMauc41OKJWOz0G
	4kvDQyZk8flOoHWvpdBErJXWve4dhyTM6bqxDT6wRuEDAxXV9hMwPKL/v+3TFxko25UnTLquuD2
	aZUZeYD7xLioYdUrtmWZko1ohzVDH3ygQtN00aCxgJz7ENXf7c8RQwGgIDTXJjpBLu+dosNPr1q
	MKLh4YcoK4xe+/8eS7XbOACTjC4TRbMYlcS5TF3tgqgcI8yo3AgquUj0+IN2BzAOjhyy31Gz/8Q
	jD/yUfi1PSw/AqGk1ZFvSFuCYxU1wbz8OFhslavMvxS1EUqUYfEH74BnEiiWpqZY2L9nfMO+NDD
	T8Lq0NwP4kYZP7kgVl5xCcjz/9SPu4PHBeFC44Q6Iw==
X-Received: by 2002:a17:906:c149:b0:c49:b393:f1ab with SMTP id a640c23a62f3a-c526247028cmr616684366b.30.1796644942391;
        Mon, 07 Dec 2026 04:02:22 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dce37dc3aesm250637f8f.42.2026.12.07.04.02.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:02:20 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 10/30] rtc: test the symbol that guards rtc_nvmem_register()
Date: Mon,  7 Dec 2026 15:01:45 +0300
Message-ID: <20261207120205.1383217-11-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
References: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_040226_696898_FE2106DE 
X-CRM114-Status: GOOD (  12.08  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  include/linux/rtc.h only declares rtc_nvmem_register() as
   a prototype under CONFIG_NVMEM, but the implementation in drivers/rtc/nvmem.c
    is built with CONFIG_RTC_NVMEM. RTC_NVMEM is a user visible opti [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:630 listed in]
                             [list.dnswl.org]
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
 -0.0 DMARC_PASS             DMARC pass policy
X-BeenThere: barebox@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <barebox.lists.infradead.org>
List-Unsubscribe: <http://lists.infradead.org/mailman/options/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=unsubscribe>
List-Archive: <http://lists.infradead.org/pipermail/barebox/>
List-Post: <mailto:barebox@lists.infradead.org>
List-Help: <mailto:barebox-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=subscribe>
Sender: "barebox" <barebox-bounces@lists.infradead.org>
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	R_SPF_ALLOW(-0.20)[+mx:c];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MAILLIST(-0.20)[mailman];
	RCVD_IN_DNSWL_MED(-0.20)[198.137.202.133:from];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	RCVD_COUNT_THREE(0.00)[4];
	RCPT_COUNT_TWO(0.00)[2];
	ARC_NA(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	TO_DN_SOME(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	MIME_TRACE(0.00)[0:+];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	FREEMAIL_FROM(0.00)[gmail.com];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	FORGED_SENDER_MAILLIST(0.00)[];
	RECEIVED_SPAMHAUS_PBL(0.00)[95.161.223.236:received];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	TAGGED_RCPT(0.00)[];
	ASN(0.00)[asn:7247, ipnet:198.137.202.0/24, country:US];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::630:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: EA5E920002C
X-Rspamd-Server: mx1
X-Stat-Signature: jc3hs4jjrh6btwcboo7i3azuckydaqer

include/linux/rtc.h only declares rtc_nvmem_register() as a prototype
under CONFIG_NVMEM, but the implementation in drivers/rtc/nvmem.c is
built with CONFIG_RTC_NVMEM. RTC_NVMEM is a user visible option that
depends on NVMEM and defaults to y, so with COMPILE_TEST it can be
switched off while CONFIG_NVMEM stays enabled.

rtc-pcf85063.c then calls the function through what is supposed to be a
stub, which does not exist because the #else branch was never taken:

  drivers/rtc/rtc-pcf85063.c: in function `pcf85063_probe':
  rtc-pcf85063.c:(.text+0x32f): undefined reference to
      `rtc_nvmem_register'

Test CONFIG_RTC_NVMEM instead, matching the Makefile that builds the
implementation.

Fixes: f3c6b3fb2dd8 ("rtc: add PCF85063 RTC and NVMEM support")
Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 include/linux/rtc.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/rtc.h b/include/linux/rtc.h
index 43c8fb248f..4eaef7c595 100644
--- a/include/linux/rtc.h
+++ b/include/linux/rtc.h
@@ -64,7 +64,7 @@ static inline bool is_leap_year(unsigned int year)
 	return (!(year % 4) && (year % 100)) || !(year % 400);
 }
 
-#ifdef CONFIG_NVMEM
+#if IS_ENABLED(CONFIG_RTC_NVMEM)
 int rtc_nvmem_register(struct rtc_device *rtc,
 		       struct nvmem_config *nvmem_config);
 #else
-- 
2.54.0



